# TutoringEscrow Smart Contract

## Description

TutoringEscrow is a decentralized smart contract built on the Aptos blockchain that facilitates secure peer-to-peer tutoring payments. The contract acts as an escrow service, holding student payments until both parties confirm the completion of a tutoring session.

### Key Features:
- **Secure Payment Holding**: Student funds are safely held in the contract until session completion
- **Dual Attestation**: Both tutor and student must confirm session completion before payment release
- **Automated Release**: Funds are automatically transferred to the tutor once both parties attest
- **Built on Aptos**: Leverages the security and efficiency of the Aptos blockchain

### How It Works:
1. **Session Creation**: Student creates an escrow by depositing payment and specifying the tutor
2. **Session Completion**: After the tutoring session, both parties attest to its completion
3. **Payment Release**: Once both attestations are received, payment is automatically released to the tutor

## Vision

Our vision is to create a trustless, transparent ecosystem for educational services where:

- **Students** can confidently pay for tutoring services knowing their funds are protected
- **Tutors** are guaranteed payment upon successful session completion
- **Educational platforms** can integrate secure payment rails without handling funds directly
- **Global accessibility** enables tutoring relationships across borders without traditional payment barriers

We aim to eliminate payment disputes, reduce transaction costs, and increase trust in peer-to-peer educational marketplaces.

## Future Scope

### Planned Enhancements:

#### 🔒 **Security & Governance**
- **Dispute Resolution**: Multi-signature arbitration system for contested sessions
- **Timelock Mechanisms**: Automatic refunds if sessions aren't completed within specified timeframes
- **Reputation System**: On-chain rating system for tutors and students

#### 💰 **Payment Features**
- **Multi-Token Support**: Accept various cryptocurrencies beyond AptosCoin
- **Partial Payments**: Support for milestone-based payments in longer tutoring programs
- **Subscription Models**: Recurring payment handling for ongoing tutoring relationships

#### 🎓 **Educational Integration**
- **Credential Verification**: Integration with educational credential systems
- **Session Metadata**: Store session topics, duration, and learning outcomes on-chain
- **Achievement NFTs**: Mint completion certificates as NFTs

#### 🔧 **Platform Features**
- **Batch Operations**: Handle multiple sessions simultaneously
- **Fee Structure**: Configurable platform fees for marketplace integration
- **Analytics Dashboard**: Transaction history and performance metrics

#### 🌐 **Ecosystem Expansion**
- **Cross-Chain Compatibility**: Bridge to other blockchain networks
- **Mobile SDK**: Easy integration for educational mobile applications
- **API Gateway**: RESTful APIs for traditional web application integration

## Contract Address

```
Network: Aptos Mainnet
Contract Address: [TO_BE_DEPLOYED]
Module Name: MyModule::TutoringEscrow
```

```
Network: Aptos Testnet
Contract Address: [TESTNET_ADDRESS]
Module Name: MyModule::TutoringEscrow
```

```
Network: Aptos Devnet
Contract Address: [DEVNET_ADDRESS]
Module Name: MyModule::TutoringEscrow
```

---

## Usage

### Creating a Session
```move
public entry fun create_session(
    student: &signer,
    tutor: address,
    amount: u64
)
```

### Attesting Session Completion
```move
public entry fun attest_and_release(
    caller: &signer,
    student_addr: address,
)
```

## Error Codes
- `E_ALREADY_ATTESTED (1)`: Caller has already attested to this session
- `E_ESCROW_NOT_FOUND (2)`: No escrow found for the specified student address
- `E_INVALID_CALLER (3)`: Caller is neither the tutor nor the student

---

transistion id :- 0xe3930c81cb8b894adb3ed1a550e9b3838b4c41fd4bc9645ca085d3db93a83860
<img width="1888" height="893" alt="Screenshot 2025-08-16 151302" src="https://github.com/user-attachments/assets/4bae930f-72f5-4851-b03a-0d257ee27b7e" />



