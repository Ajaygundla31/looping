resource "azurerm_resource_group" "Rgs" {
  name = var.azurerm_resource_group
  location = var.azurerm_location
}

resource "azurerm_virtual_network" "example-1" {
  name                = "Vnet_2"
  resource_group_name = azurerm_resource_group.Rgs.name
  address_space       = ["10.0.0.0/22"]
  location            = azurerm_resource_group.Rgs.location
}
resource "azurerm_subnet" "snet1" {
  name = "Snet-1"
  virtual_network_name = azurerm_virtual_network.example-1.name
  address_prefixes = ["10.0.0.0/24"]
  resource_group_name = var.azurerm_resource_group  
}

resource "azurerm_virtual_network" "example-2" {
  name                = "peternetwork2"
  resource_group_name = azurerm_resource_group.Rgs.name
  address_space       = ["10.0.0.0/22"]
  location            = azurerm_resource_group.Rgs.location
}
resource "azurerm_subnet" "Snet2" {
  name = "Snet-2"
  resource_group_name = var.azurerm_resource_group
  address_prefixes = ["10.0.0.0/24"]
  virtual_network_name = azurerm_virtual_network.example-2.name
}

resource "azurerm_virtual_network_peering" "example-1" {
  name                      = "peer1to2"
  resource_group_name       = azurerm_resource_group.Rgs.name
  virtual_network_name      = azurerm_virtual_network.example-1.name
  remote_virtual_network_id = azurerm_virtual_network.example-2.id
}

resource "azurerm_virtual_network_peering" "example-2" {
  name                      = "peer2to1"
  resource_group_name       = azurerm_resource_group.Rgs.name
  virtual_network_name      = azurerm_virtual_network.example-2.name
  remote_virtual_network_id = azurerm_virtual_network.example-1.id
}
