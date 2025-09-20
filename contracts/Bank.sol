pragma solidity >=0.8.0 <0.9.0;

contract Bank {
    string public name;
    string public cust_address;
    uint public balance;
    address public owner;
    
    event Deposit(address indexed depositor, uint amount);
    event Withdrawal(address indexed recipient, uint amount);
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    modifier onlyOwner() {
        require(msg.sender == owner, "Only owner can call this function");
        _;
    }

    constructor(string memory _name, string memory _cust_address, uint _balance) {
        name = _name;
        cust_address = _cust_address;
        balance = _balance;
        owner = msg.sender;
    } 

    function addBalance(uint _amount) public onlyOwner {
        balance += _amount;
        emit Deposit(msg.sender, _amount);
    }

    function getBalance() public view returns (uint) {
        return balance;
    }

    function withdraw(uint _amount) public onlyOwner {
        require(_amount <= balance, "Insufficient balance");
        balance -= _amount;
        payable(owner).transfer(_amount);
        emit Withdrawal(owner, _amount);
    }

    function transferOwnership(address newOwner) public onlyOwner {
        require(newOwner != address(0), "New owner cannot be zero address");
        emit OwnershipTransferred(owner, newOwner);
        owner = newOwner;
    }

    // Function to receive Ether
    receive() external payable {
        balance += msg.value;
        emit Deposit(msg.sender, msg.value);
    }

    // Fallback function in case someone sends data without a function call
    fallback() external payable {
        balance += msg.value;
        emit Deposit(msg.sender, msg.value);
    }
}