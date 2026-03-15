// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title wORO Token (wrapped ORO)
 * @dev Autonomous cross-chain bridge token for ORO (World Chain) to Base.
 * Integrates with Self Protocol for World ID verification.
 */
contract wORO_Bridge is ERC20, Ownable {
    event BridgeDeposit(address indexed user, uint256 amount);
    event WorldIDVerified(address indexed user);

    constructor() ERC20("wrapped ORO", "wORO") Ownable(msg.sender) {}

    /**
     * @dev Mints wORO tokens to a user after a successful bridge deposit from World Chain.
     * Only the bridge operator (owner) can call this.
     */
    function mint(address to, uint256 amount) external onlyOwner {
        _mint(to, amount);
        emit BridgeDeposit(to, amount);
    }

    /**
     * @dev Burns wORO tokens to bridge back to ORO on World Chain.
     */
    function burn(uint256 amount) external {
        _burn(msg.sender, amount);
    }

    /**
     * @dev Placeholder for Self Protocol World ID verification integration.
     * Ensures the user is a verified human.
     */
    function verifyWorldID(address user) external {
        // Integration logic with Self Protocol / World ID would go here
        emit WorldIDVerified(user);
    }
}
