terraform {
    required_providers {
        azurerm = {
            source = "hashicorp/azurerm"
            version = "4.52.0"
        }
    }
    backend "azurerm" {
      resource_group_name = "rock_backend-vbk"
      storage_account_name = "rockbackend031"
      container_name = "tfstate"
      key = "dev.terraform.tfstate"
    }
}

provider "azurerm" {
    features {}
    subscription_id = "6b085240-a951-404c-8e9c-110ec63f18de"
}