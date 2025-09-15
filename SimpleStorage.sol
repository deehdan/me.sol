//SPDX-License-Identifier: MIT
pragma solidity 0.8.18; //version

contract SimpleStorage {

uint256 public favoriteNumber;

struct Person {
    uint256 myFavoriteNumber;
    string name;
}

Person public my_friend = Person(7, 'John');

function store(uint256 _favoriteNumber)
public {
    favoriteNumber = _favoriteNumber;
}

function retrieve()
public view returns(uint256){
    return favoriteNumber;
}

Person [] public ListofPeople;

mapping( string => uint256) public nameToFavoriteNumber;

function addPerson ( string memory _name, uint256 _favoriteNumber) 
public {
    ListofPeople.push( Person ( _favoriteNumber, _name));
    nameToFavoriteNumber[_name] = _favoriteNumber;
    }

}