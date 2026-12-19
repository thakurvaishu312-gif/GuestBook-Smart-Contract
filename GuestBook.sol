// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract GuestBook {

    struct Message {
        address sender;
        string message;
    }

    Message[] public messages;

    event NewMessage(address sender, string message);

    function postMessage(string memory _message) public {
        messages.push(Message(msg.sender, _message));
        emit NewMessage(msg.sender, _message);
    }

    function getMessageCount() public view returns (uint) {
        return messages.length;
    }

    function getMessage(uint index) public view returns (address, string memory) {
        require(index < messages.length, "Invalid index");
        Message memory msgData = messages[index];
        return (msgData.sender, msgData.message);
    }
}