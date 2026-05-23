//SPDX-License-Identifier:MIT
pragma solidiy ^0.8.0;
contract SecureVault{
mapping(address=>uint) public balance;
address public owner;
bool public paused;
contructor(){
owner = msg.sender;
}
modifier onlyOwner{
require(msg.sender == owner, "Not Owner");
_;
}
function deposit() public payable notPaused {
require(msg.value>0);
balance[msg.sender] += msg.value;
}

function withdraw(uint amount) public notPaused{
require(balance[msg.sender] >= amount);
balance[msg.sender] -= amount;
(bool success, ) = payable(msg.sender).call{value:amount}("");
require(success);

function pause() public onlyOwner{
paused=true;
}
function unpause() public onlyOwner{
paused=false;
}
function transferOwnership(address x) external onlyOwner {
require(x != address(0), "Invalid new user");
owner = x;
receive() external payable{}
}

