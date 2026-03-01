// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract WETH is ERC20 {
    constructor() ERC20("Wrapped Ether", "WETH") {}

    function mint() public payable {
        require(msg.value > 0, "WETH: must send ETH");
        _mint(msg.sender, msg.value);
    }

    function burn(uint256 amount) public {
        require(balanceOf(msg.sender) >= amount, "WETH: insufficient balance");
        _burn(msg.sender, amount);
        payable(msg.sender).transfer(amount);
    }

    function getReserve(address user) public view returns (uint256) {
        return balanceOf(user);
    }
}
