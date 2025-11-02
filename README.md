# Anecdote-Compression-Codec

> Losslessly compresses long stories into punchy, actually-relevant snippets.

## Overview

The Anecdote-Compression-Codec is a blockchain-based smart contract system designed to transform lengthy, meandering stories into concise, impactful narratives. Built on the Stacks blockchain using Clarity smart contracts, this system ensures that every story maintains its essence while eliminating unnecessary tangents and preserving critical punchlines.

## Problem Statement

In our fast-paced digital world, attention spans are shrinking while story complexity continues to grow. People often lose their audience with:
- Meandering subplots that derail the main narrative
- Excessively long setups without timely payoffs
- Tangential details that dilute the core message
- Lost punchlines buried under layers of unnecessary context

## Solution

The Anecdote-Compression-Codec provides a decentralized, transparent system for story compression through two specialized smart contracts that work in harmony:

1. **Tangent-Elimination-Filter**: Removes meandering subplots without harming the vibe
2. **Punchline-Preservation-Layer**: Guarantees setup payoff within 30 seconds or less

## Architecture

### System Components

```
┌─────────────────────────────────────────┐
│   Anecdote-Compression-Codec System    │
├─────────────────────────────────────────┤
│                                         │
│  ┌───────────────────────────────────┐ │
│  │ Tangent-Elimination-Filter        │ │
│  │ - Story intake & analysis         │ │
│  │ - Tangent detection               │ │
│  │ - Subplot filtering               │ │
│  │ - Narrative coherence maintenance │ │
│  └───────────────────────────────────┘ │
│                                         │
│  ┌───────────────────────────────────┐ │
│  │ Punchline-Preservation-Layer      │ │
│  │ - Setup identification            │ │
│  │ - Payoff timing enforcement       │ │
│  │ - Impact measurement              │ │
│  │ - Quality assurance               │ │
│  └───────────────────────────────────┘ │
│                                         │
└─────────────────────────────────────────┘
```

### Contract Responsibilities

#### Tangent-Elimination-Filter
- **Story Registration**: Accept and register new stories for processing
- **Tangent Detection**: Identify narrative deviations and unnecessary subplots
- **Filtering Logic**: Remove irrelevant content while maintaining story flow
- **Vibe Preservation**: Ensure the story's tone and essence remain intact
- **Compression Metrics**: Track compression ratios and efficiency

#### Punchline-Preservation-Layer
- **Setup Analysis**: Identify story setups and their corresponding payoffs
- **Timing Enforcement**: Ensure punchlines deliver within optimal timeframes
- **Impact Scoring**: Rate the effectiveness of compressed narratives
- **Quality Control**: Validate that compressed stories maintain entertainment value
- **Performance Tracking**: Monitor system effectiveness over time

## Features

### Core Functionality
- **Lossless Compression**: Maintain story integrity while reducing length
- **Automated Detection**: AI-powered identification of tangents and key elements
- **Vibe Preservation**: Keep the story's original tone and feel
- **Time Optimization**: Guarantee impactful delivery within 30 seconds
- **Transparency**: All compression decisions recorded on-chain
- **Immutability**: Permanent record of original and compressed versions

### Technical Features
- Written in Clarity for the Stacks blockchain
- Gas-optimized smart contract operations
- Comprehensive error handling
- Event logging for transparency
- Read-only functions for efficient queries
- Modular architecture for easy upgrades

## Getting Started

### Prerequisites
- [Clarinet](https://github.com/hirosystems/clarinet) installed
- Basic understanding of Clarity smart contracts
- Stacks wallet for deployment

### Installation

```bash
# Clone the repository
git clone https://github.com/maryamango9090-source/Anecdote-Compression-Codec.git

# Navigate to project directory
cd Anecdote-Compression-Codec

# Install dependencies
npm install
```

### Development

```bash
# Check contract syntax
clarinet check

# Run tests
clarinet test

# Open Clarinet console
clarinet console
```

### Testing Contracts

```bash
# Run all tests
npm test

# Run specific test file
npm test -- tests/tangent-elimination-filter.test.ts
```

## Usage

### Registering a Story

```clarity
;; Register a new story for compression
(contract-call? .tangent-elimination-filter register-story 
  "Once upon a time, there was a developer who..."
  u1000)
```

### Processing Compression

```clarity
;; Process story compression
(contract-call? .tangent-elimination-filter compress-story story-id)
```

### Validating Punchline Timing

```clarity
;; Check punchline delivery timing
(contract-call? .punchline-preservation-layer validate-timing story-id)
```

## Contract Functions

### Tangent-Elimination-Filter

#### Public Functions
- `register-story`: Submit a new story for compression
- `compress-story`: Execute compression algorithm
- `update-compression-params`: Adjust filtering parameters
- `retrieve-compressed`: Get compressed version

#### Read-Only Functions
- `get-story-details`: Retrieve story information
- `get-compression-ratio`: Calculate compression efficiency
- `check-vibe-score`: Assess narrative preservation

### Punchline-Preservation-Layer

#### Public Functions
- `register-punchline`: Mark story climax points
- `validate-timing`: Check payoff delivery time
- `rate-impact`: Score punchline effectiveness
- `update-thresholds`: Modify timing requirements

#### Read-Only Functions
- `get-punchline-data`: Retrieve punchline information
- `calculate-timing`: Measure setup-to-payoff duration
- `get-impact-score`: Query effectiveness ratings

## Data Structures

### Story Record
```clarity
{
  story-id: uint,
  author: principal,
  original-content: (string-utf8 10000),
  compressed-content: (optional (string-utf8 5000)),
  word-count-original: uint,
  word-count-compressed: uint,
  compression-ratio: uint,
  vibe-score: uint,
  status: (string-ascii 20),
  timestamp: uint
}
```

### Punchline Record
```clarity
{
  punchline-id: uint,
  story-id: uint,
  setup-position: uint,
  payoff-position: uint,
  timing-seconds: uint,
  impact-score: uint,
  validated: bool
}
```

## Error Codes

| Code | Error | Description |
|------|-------|-------------|
| u100 | ERR_UNAUTHORIZED | Caller lacks permission |
| u101 | ERR_STORY_NOT_FOUND | Story ID doesn't exist |
| u102 | ERR_INVALID_INPUT | Malformed input data |
| u103 | ERR_ALREADY_COMPRESSED | Story already processed |
| u104 | ERR_COMPRESSION_FAILED | Compression algorithm error |
| u200 | ERR_TIMING_EXCEEDED | Punchline delivery too slow |
| u201 | ERR_NO_PUNCHLINE | No climax detected |
| u202 | ERR_INVALID_SCORE | Impact score out of range |

## Security Considerations

- **Access Control**: Only story authors can modify their submissions
- **Data Validation**: All inputs sanitized and validated
- **Rate Limiting**: Prevents spam and abuse
- **Immutable Records**: Original stories permanently preserved
- **Transparency**: All operations logged via events

## Roadmap

### Phase 1: Core Development ✅
- [x] Contract architecture design
- [x] Basic compression logic
- [x] Punchline detection system
- [x] Initial testing suite

### Phase 2: Enhancement (Current)
- [ ] Advanced NLP integration
- [ ] Multi-language support
- [ ] Batch processing capabilities
- [ ] Performance optimizations

### Phase 3: Ecosystem Growth
- [ ] Web interface development
- [ ] Mobile app integration
- [ ] Community voting features
- [ ] Marketplace for compressed stories

## Contributing

We welcome contributions! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## Testing

```bash
# Run comprehensive test suite
npm test

# Check contract syntax
clarinet check

# Generate coverage report
npm run coverage
```

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Contact

**Project Maintainer**: maryamango9090-source

**GitHub**: [https://github.com/maryamango9090-source/Anecdote-Compression-Codec](https://github.com/maryamango9090-source/Anecdote-Compression-Codec)

## Acknowledgments

- Stacks Foundation for blockchain infrastructure
- Clarinet team for development tools
- Community contributors and testers

## References

- [Clarity Language Reference](https://docs.stacks.co/clarity)
- [Stacks Blockchain Documentation](https://docs.stacks.co)
- [Clarinet Documentation](https://docs.hiro.so/clarinet)

---

**Built with ❤️ on the Stacks blockchain**
