terraform {
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = ">=3.0.0"
        }
    }
}
provider "azurerm" {
    features {}
    subscription_id = "##############################"
  
}

//Use case example of how to add tags to an existing resource. The minimal resource configrurations are needed to demonstrate adding tags..
//Make sure to import the existing azure resources using the terminal to avoid duplication of resources. 
//Make sure that the resource name, rg, location and other parameters match the existing resource in azure.
//To import azure resources use: 
//"import azurerm_virtual_network.vnet /subscriptions/<SUB ID>/resourceGroups/rg-tags/providers/Microsoft.Network/virtualNetworks/vnet-tags"

resource "azurerm_virtual_network" "vnet"{
    //same as mentioned in the portal
    
    name = "vnet-tags"
    resource_group_name = "rg-tags"
    address_space = ["10.0.0.0/16"]
    location = "westus2"

//Two tags are created below
  tags = { 
    environment = "Production"
    department  = "IT"
   }
}