pragma solidity ^0.8.0;

// SPDX-License-Identifier: MIT

contract HospitalPharmacy {
    address public owner;

    struct Patient {
        bool hasArrived;
        bool calledToPharmacy;
    }

    mapping(address => Patient) public patients;

    event PatientArrived(address indexed patient);
    event CalledToPharmacy(address indexed patient);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this.");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    // Patient marks their arrival at the hospital
    function arriveAtHospital() public {
        require(!patients[msg.sender].hasArrived, "Already arrived.");
        patients[msg.sender].hasArrived = true;
        emit PatientArrived(msg.sender);
    }

    // Owner checks if patient has arrived and calls them to pharmacy
    function callToPharmacy(address patientAddr) public onlyOwner {
        require(patients[patientAddr].hasArrived, "Patient has not arrived.");
        require(!patients[patientAddr].calledToPharmacy, "Already called.");
        patients[patientAddr].calledToPharmacy = true;
        emit CalledToPharmacy(patientAddr);
    }

    // Check if patient has arrived
    function hasPatientArrived(address patientAddr) public view returns (bool) {
        return patients[patientAddr].hasArrived;
    }

    // Check if patient has been called to pharmacy
    function isCalledToPharmacy(address patientAddr) public view returns (bool) {
        return patients[patientAddr].calledToPharmacy;
    }

    // Owner can transfer ownership
    function transferOwnership(address newOwner) public onlyOwner {
        require(newOwner != address(0), "Invalid address.");
        owner = newOwner;
    }
}