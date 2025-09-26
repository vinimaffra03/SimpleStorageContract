// SPDX-License-Identifier: SEE LICENSE IN LICENSE
pragma solidity 0.8.30;

contract SimpleStorage {
    // declaring varial for the favorite number
    uint256 public myFavoriteNumber;

    // creating a struct for Person
    struct Person {
        uint256 favoriteNumber;
        string name;
    }

    // declaring the array for person by listOfPeople
    Person[] public listOfPeople;

    mapping(string => uint256) public nameToFavoriteNumber;

    // func to store the number typed by the user
    function store(uint256 _favoriteNumber) public {
        myFavoriteNumber = _favoriteNumber;
    }

    // func to show the number
    function retrieve() public view returns (uint256) {
        return myFavoriteNumber;
    }

    // main func to add a new person to the struct Person and storing data by memory type of storage
    function addPerson(string memory _name, uint256 _favoriteNumber) public {
        listOfPeople.push(Person(_favoriteNumber, _name));
        nameToFavoriteNumber[_name] = _favoriteNumber;
    }
}