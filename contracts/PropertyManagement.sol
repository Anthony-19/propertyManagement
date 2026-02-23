// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;
import "@openzeppelin/contracts/token/ERC20/IERC20.sol";

contract PropertyManagement{
    
    // address public _owner;
   IERC20 public token;
   address public _admin;
    constructor(address _tokenAddress) {
        token = IERC20(_tokenAddress); //using the structure IERC20 structure to get the function and method from your tokenAddress
        _admin = msg.sender;
    }

    modifier onlyAdmin(){
        require(msg.sender == _admin, "Only admin can perform this transaction");
        _;
    }
    struct Property {
        uint id;
        address buyerAddress;
        string name;
        string location;
        uint price;
        bool forSale;
        bool isSold;
    }
    mapping (address => Property) public propertyMap;

    Property public property;
    Property[] public properties;

    uint uniqueIdentifier = 0;



    function createProperty(string memory _name,string memory _location,uint _price, bool _isSold) external {
        uniqueIdentifier = uniqueIdentifier + 1;
        Property memory buyers = Property({
            id: uniqueIdentifier,
            buyerAddress: msg.sender,
            name: _name,
            location: _location,
            price: _price,
            forSale: false,
            isSold: _isSold
        });
        properties.push(buyers);
        propertyMap[msg.sender] = buyers;
    }

    function removeProperties(address _user, uint _id) onlyAdmin external {
        delete propertyMap[_user];
        // Property storage propertyToRemove = properties[properties.length - 1];
        // properties[_id] = propertyToRemove;
        // properties.pop();
        for(uint i = 0; i < properties.length; i++){
            if(properties[i].id == _id){
                properties[i] = properties[properties.length - 1];
                properties.pop();
                break;
            }
        }


    }

    function getALlProperties() view public returns (Property[] memory) {
        return properties;
    }

    function purchaseProperty( uint _amount, address _buyerAddress) external{
        require(msg.sender == _admin, "Only admin can mint tokens");
        token.transferFrom(_admin,_buyerAddress, _amount);
    }

}

// create a property.
// add intuitive property details during creation.
// remove a property.
// get all properties.
// properties are for sale and have their prices.
// buy / purchase property.
// use the openzeppellin library for payments with your own token.
// Introduce the use of role based access with modifiers.