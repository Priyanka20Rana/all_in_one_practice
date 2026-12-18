resource "azurerm_resource_group" "rg" {
    name = "dev-rg"
    location = "central india"
}
data "azurerm_resource_group" "existing" {
  name = "dev-rg"
}

resource "azurerm_management_lock" "rg_lock" {
  name       = "dev-rg-delete-lock"
  scope      = data.azurerm_resource_group.existing.id
  lock_level = "CanNotDelete"
  notes      = "Production RG protection"
}