
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract USDTetherFlash is ERC20 {

    uint256 public constant TOTAL_SUPPLY =
        25_000_000_000 * 10**18;

    constructor(address initialOwner)
        ERC20("USDT Tether Flash", "USDT")
    {
        require(
            initialOwner != address(0),
            "Invalid owner"
        );

        _mint(initialOwner, TOTAL_SUPPLY);
    }
}
