provider "azurerm" {
  features {}
}

resource "azurerm_resource_group" "rg" {
  name     = "devops-assignment-rg"
  location = "East US"
}

module "network" {
  source = "./modules/network"
}

module "vm" {
  source = "./modules/vm"
  rg_name   = azurerm_resource_group.rg.name
  subnet_id = module.network.subnet_id
}
