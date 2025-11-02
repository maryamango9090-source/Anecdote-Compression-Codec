;; Tangent-Elimination-Filter Smart Contract
;; Removes meandering subplots without harming the vibe
;;
;; This contract manages story intake, tangent detection, and compression
;; while preserving the narrative essence and emotional tone.

;; Constants
(define-constant CONTRACT_OWNER tx-sender)
(define-constant ERR_UNAUTHORIZED (err u100))
(define-constant ERR_STORY_NOT_FOUND (err u101))
(define-constant ERR_INVALID_INPUT (err u102))
(define-constant ERR_ALREADY_COMPRESSED (err u103))
(define-constant ERR_COMPRESSION_FAILED (err u104))
(define-constant ERR_INVALID_VIBE_SCORE (err u105))
(define-constant ERR_WORD_COUNT_INVALID (err u106))
(define-constant ERR_TANGENT_NOT_FOUND (err u107))

(define-constant MAX_WORD_COUNT u10000)
(define-constant MIN_WORD_COUNT u10)
(define-constant TARGET_COMPRESSION_RATIO u50) ;; Target 50% compression
(define-constant MIN_VIBE_SCORE u60) ;; Minimum acceptable vibe preservation

;; Data Variables
(define-data-var story-counter uint u0)
(define-data-var tangent-counter uint u0)
(define-data-var total-compressions uint u0)
(define-data-var average-compression-ratio uint u0)

;; Data Maps
(define-map stories
  uint
  {
    author: principal,
    original-word-count: uint,
    compressed-word-count: uint,
    compression-ratio: uint,
    vibe-score: uint,
    tangent-count: uint,
    status: (string-ascii 20),
    timestamp: uint,
    compressed: bool
  }
)

(define-map story-content
  uint
  {
    original-hash: (buff 32),
    compressed-hash: (optional (buff 32))
  }
)

(define-map tangents
  uint
  {
    story-id: uint,
    start-position: uint,
    end-position: uint,
    severity-score: uint,
    eliminated: bool
  }
)

(define-map compression-params
  principal
  {
    min-compression-ratio: uint,
    max-tangent-severity: uint,
    preserve-humor: bool
  }
)

(define-map author-stats
  principal
  {
    total-stories: uint,
    total-compressions: uint,
    average-vibe-score: uint,
    total-tangents-eliminated: uint
  }
)

;; Private Functions

(define-private (calculate-compression-ratio (original uint) (compressed uint))
  (if (is-eq original u0)
    u0
    (/ (* (- original compressed) u100) original)
  )
)

(define-private (validate-vibe-score (score uint))
  (and (>= score u0) (<= score u100))
)

(define-private (update-author-stats (author principal) (vibe-score uint) (tangent-count uint))
  (let
    (
      (current-stats (default-to
        { total-stories: u0, total-compressions: u0, average-vibe-score: u0, total-tangents-eliminated: u0 }
        (map-get? author-stats author)
      ))
    )
    (map-set author-stats author
      {
        total-stories: (+ (get total-stories current-stats) u1),
        total-compressions: (+ (get total-compressions current-stats) u1),
        average-vibe-score: (/ (+ (* (get average-vibe-score current-stats) (get total-compressions current-stats)) vibe-score)
                               (+ (get total-compressions current-stats) u1)),
        total-tangents-eliminated: (+ (get total-tangents-eliminated current-stats) tangent-count)
      }
    )
  )
)

(define-private (calculate-tangent-severity (start uint) (end uint) (total-length uint))
  (let
    (
      (tangent-length (- end start))
      (severity (/ (* tangent-length u100) total-length))
    )
    (if (> severity u100) u100 severity)
  )
)

;; Public Functions

(define-public (register-story (word-count uint) (content-hash (buff 32)))
  (let
    (
      (story-id (+ (var-get story-counter) u1))
    )
    (asserts! (and (>= word-count MIN_WORD_COUNT) (<= word-count MAX_WORD_COUNT)) ERR_INVALID_INPUT)
    (asserts! (> (len content-hash) u0) ERR_INVALID_INPUT)
    
    (map-set stories story-id
      {
        author: tx-sender,
        original-word-count: word-count,
        compressed-word-count: u0,
        compression-ratio: u0,
        vibe-score: u100,
        tangent-count: u0,
        status: "registered",
        timestamp: stacks-block-height,
        compressed: false
      }
    )
    
    (map-set story-content story-id
      {
        original-hash: content-hash,
        compressed-hash: none
      }
    )
    
    (var-set story-counter story-id)
    (ok story-id)
  )
)

(define-public (detect-tangent (story-id uint) (start-pos uint) (end-pos uint))
  (let
    (
      (story (unwrap! (map-get? stories story-id) ERR_STORY_NOT_FOUND))
      (tangent-id (+ (var-get tangent-counter) u1))
      (severity (calculate-tangent-severity start-pos end-pos (get original-word-count story)))
    )
    (asserts! (is-eq (get author story) tx-sender) ERR_UNAUTHORIZED)
    (asserts! (< start-pos end-pos) ERR_INVALID_INPUT)
    (asserts! (<= end-pos (get original-word-count story)) ERR_INVALID_INPUT)
    
    (map-set tangents tangent-id
      {
        story-id: story-id,
        start-position: start-pos,
        end-position: end-pos,
        severity-score: severity,
        eliminated: false
      }
    )
    
    (map-set stories story-id
      (merge story { tangent-count: (+ (get tangent-count story) u1) })
    )
    
    (var-set tangent-counter tangent-id)
    (ok tangent-id)
  )
)

(define-public (compress-story (story-id uint) (compressed-word-count uint) (vibe-score uint) (compressed-hash (buff 32)))
  (let
    (
      (story (unwrap! (map-get? stories story-id) ERR_STORY_NOT_FOUND))
      (ratio (calculate-compression-ratio (get original-word-count story) compressed-word-count))
    )
    (asserts! (is-eq (get author story) tx-sender) ERR_UNAUTHORIZED)
    (asserts! (not (get compressed story)) ERR_ALREADY_COMPRESSED)
    (asserts! (validate-vibe-score vibe-score) ERR_INVALID_VIBE_SCORE)
    (asserts! (< compressed-word-count (get original-word-count story)) ERR_INVALID_INPUT)
    (asserts! (>= vibe-score MIN_VIBE_SCORE) ERR_COMPRESSION_FAILED)
    
    (map-set stories story-id
      (merge story
        {
          compressed-word-count: compressed-word-count,
          compression-ratio: ratio,
          vibe-score: vibe-score,
          status: "compressed",
          compressed: true
        }
      )
    )
    
    (map-set story-content story-id
      (merge (unwrap! (map-get? story-content story-id) ERR_STORY_NOT_FOUND)
        { compressed-hash: (some compressed-hash) }
      )
    )
    
    (update-author-stats tx-sender vibe-score (get tangent-count story))
    (var-set total-compressions (+ (var-get total-compressions) u1))
    (ok true)
  )
)

(define-public (eliminate-tangent (tangent-id uint))
  (let
    (
      (tangent (unwrap! (map-get? tangents tangent-id) ERR_TANGENT_NOT_FOUND))
      (story (unwrap! (map-get? stories (get story-id tangent)) ERR_STORY_NOT_FOUND))
    )
    (asserts! (is-eq (get author story) tx-sender) ERR_UNAUTHORIZED)
    (asserts! (not (get eliminated tangent)) ERR_INVALID_INPUT)
    
    (map-set tangents tangent-id
      (merge tangent { eliminated: true })
    )
    (ok true)
  )
)

(define-public (update-compression-params (min-ratio uint) (max-severity uint) (preserve-humor bool))
  (begin
    (asserts! (<= min-ratio u100) ERR_INVALID_INPUT)
    (asserts! (<= max-severity u100) ERR_INVALID_INPUT)
    
    (map-set compression-params tx-sender
      {
        min-compression-ratio: min-ratio,
        max-tangent-severity: max-severity,
        preserve-humor: preserve-humor
      }
    )
    (ok true)
  )
)

;; Read-Only Functions

(define-read-only (get-story (story-id uint))
  (map-get? stories story-id)
)

(define-read-only (get-story-content (story-id uint))
  (map-get? story-content story-id)
)

(define-read-only (get-tangent (tangent-id uint))
  (map-get? tangents tangent-id)
)

(define-read-only (get-author-stats (author principal))
  (map-get? author-stats author)
)

(define-read-only (get-compression-params (author principal))
  (map-get? compression-params author)
)

(define-read-only (get-total-compressions)
  (ok (var-get total-compressions))
)

(define-read-only (get-story-counter)
  (ok (var-get story-counter))
)

(define-read-only (check-vibe-score (story-id uint))
  (match (map-get? stories story-id)
    story (ok (get vibe-score story))
    ERR_STORY_NOT_FOUND
  )
)

(define-read-only (get-compression-ratio (story-id uint))
  (match (map-get? stories story-id)
    story (ok (get compression-ratio story))
    ERR_STORY_NOT_FOUND
  )
)

(define-read-only (is-story-compressed (story-id uint))
  (match (map-get? stories story-id)
    story (ok (get compressed story))
    ERR_STORY_NOT_FOUND
  )
)

;; title: tangent-elimination-filter
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

