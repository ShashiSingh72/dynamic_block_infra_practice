
module "rg" {
  source = "../../modules/resource_group"
  rgs = var.rgs
}

module "vnet" {
  depends_on = [ module.rg ]
  source = "../../modules/virtual_network"
  vnets = var.vnets
  subnets = var.subnets
}

module "nsg" {
  depends_on = [ module.rg,module.vnet ]
  source = "../../modules/nsg"
  nsgs = var.nsgs
  security_rule = var.security_rule
}