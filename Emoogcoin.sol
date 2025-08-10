/ SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v4.9.0/contracts/token/ERC20/ERC20.sol";

contract Emoogcoin is ERC20 {
    uint256 public immutable MAX_SUPPLY;

    constructor() ERC20("Emoogcoin", "EMOOG") {
        uint8 _decimals = decimals();
        MAX_SUPPLY = 400_000_000 * (10 ** uint256(_decimals));
        _mint(msg.sender, MAX_SUPPLY);
    }
}
