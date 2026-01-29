// SPDX-License-Identifier: MIT

// Layout of  Contract:
// version
// imports
// errors
// interfaces, libraries, contracts
// Type declarations
// State variables
// Events
// Modifiers
// Functions

// Layout of Functions:
// constructor
// receive function (if exists)
// fallback function (if exists)
// external
// public
// internal
// private
// view / pure

pragma solidity ^0.8.19;

import {ERC20Burnable, ERC20} from "@openzeppelin/lib/token/ERC20/extensions/ERC20Burnable.sol";
import {Ownable} from "@openzeppelin/lib/access/Ownable.sol";

/*
    @title Descentralized Stable Coin
    @author Nico Suarez
    Collateral: Exogenous (ETH & BTC )
    Minting: Algorithmic
    Relative Stability: Pegged to USD

    This is the contract meant to be governed by DSCEngine. This contract is just the ERC20 implementation of our stable coin system.
*/

contract DescentralizedStableCoin is ERC20Burnable, Ownable {
    error DescentralizedStableCoin__MustBeMoreThanZero();
    error DescentralizedStableCoin__BurnAmountExceedsBalance();
    error DescentralizedStableCoin__NotZeroAddress();

    constructor()
        ERC20("DescentralizedStableCoin", "DSC")
        Ownable(msg.sender)
    {}

    function burn(uint256 _amount) public override onlyOwner {
        uint256 balance = balanceOf(msg.sender);
        if (_amount <= 0) {
            revert DescentralizedStableCoin__MustBeMoreThanZero();
        }
        if (balance < _amount) {
            revert DescentralizedStableCoin__BurnAmountExceedsBalance();
        }
        super.burn(_amount);
    }

    function mint(
        address _to,
        uint256 _amount
    ) external onlyOwner returns (bool) {
        if (_to == address(0)) {
            revert DescentralizedStableCoin__NotZeroAddress();
        }
        if (_amount <= 0) {
            revert DescentralizedStableCoin__MustBeMoreThanZero();
        }
        _mint(_to, _amount);
        return true;
    }
}
