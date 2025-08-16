/// Escrow module for peer-to-peer tutoring payments.
module MyModule::TutoringEscrow {
    use std::signer;
    use aptos_framework::coin;
    use aptos_framework::aptos_coin::AptosCoin;

    /// Error codes for the contract.
    const E_ALREADY_ATTESTED: u64 = 1;
    const E_ESCROW_NOT_FOUND: u64 = 2;
    const E_INVALID_CALLER: u64 = 3;

    /// Struct to store the escrow data.
    struct SessionEscrow has key, store {
        tutor: address,
        student: address,
        amount: u64,
        tutor_attested: bool,
        student_attested: bool,
        funds_held: coin::Coin<AptosCoin>,
    }

    /// Creates a new tutoring session escrow.
    /// The student is the signer, and the funds are held in the contract.
    public entry fun create_session(
        student: &signer,
        tutor: address,
        amount: u64
    ) {
        assert!(!exists<SessionEscrow>(signer::address_of(student)), E_ALREADY_ATTESTED);
        
        let funds = coin::withdraw<AptosCoin>(student, amount);
        let student_addr = signer::address_of(student);

        let escrow = SessionEscrow {
            tutor,
            student: student_addr,
            amount,
            tutor_attested: false,
            student_attested: false,
            funds_held: funds,
        };
        move_to(student, escrow);
    }

    /// Attests to the completion of the session.
    public entry fun attest_and_release(
        caller: &signer,
        student_addr: address,
    ) acquires SessionEscrow {
        let caller_addr = signer::address_of(caller);
        assert!(exists<SessionEscrow>(student_addr), E_ESCROW_NOT_FOUND);
        
        let escrow = borrow_global_mut<SessionEscrow>(student_addr);

        if (caller_addr == escrow.tutor) {
            assert!(!escrow.tutor_attested, E_ALREADY_ATTESTED);
            escrow.tutor_attested = true;
        } else if (caller_addr == escrow.student) {
            assert!(!escrow.student_attested, E_ALREADY_ATTESTED);
            escrow.student_attested = true;
        } else {
            abort(E_INVALID_CALLER);
        };

        if (escrow.tutor_attested && escrow.student_attested) {
            let funds_to_release = coin::extract_all(&mut escrow.funds_held);
            coin::deposit<AptosCoin>(escrow.tutor, funds_to_release);
            
            // This needs to be called by the student to remove the resource.
            // A separate function is often better for this, but this combines it for simplicity.
            if (caller_addr == escrow.student) {
                let SessionEscrow { funds_held, .. } = move_from<SessionEscrow>(student_addr);
                coin::destroy_zero(funds_held); // Assuming funds are already sent to tutor.
            };
        }
    }
}
