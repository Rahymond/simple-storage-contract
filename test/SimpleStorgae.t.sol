// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/Simplestorage.sol";

contract SimpleStorageTest is Test {
    SimpleStorage StorageContract;

    function setUp() public {
        StorageContract = new SimpleStorage();
    }

    function testInitialValueIsZero() public {
        uint256 initialValue = StorageContract.get();
        assertEq(initialValue, 0, "Initial value should be 0");
    }

    function testSetValue() public {
        StorageContract.set(42);
        assertEq(StorageContract.get(), 42, "Value should be 42 after setting it");
    }
}