terraform {
  backend "azurerm" {
    resource_group_name  = "bknd-ps-rg"
    storage_account_name = "bknd-ps-sa"
    container_name       = "bknd-ps-con"
    key                  = "prod.terraform.tfstate"
  }
}


# az group create -n bkedResourceGroup -l eastus && az storage account create -n storageaccount0011 -g StorageAccount-ResourceGroup -l eastus --sku Standard_LRS --kind StorageV2 && az storage container create -n tfstate --account-name storageaccount0011 --auth-mode login

# az group create --name demojdrg --location "Central India"; az storage account create --name demosajd --resource-group demojdrg --location "Central India" --sku Standard_LRS; az storage container create --name democonjd --account-name demosajd