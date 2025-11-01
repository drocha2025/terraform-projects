resource "iosxe_vlan" "vlan10" {
  for_each = toset(var.switches)
  device   = each.key
  vlan_id  = "10"
  name     = "Printer"

}

resource "iosxe_vlan" "vlan20" {
  for_each = toset(var.switches)
  device   = each.key
  vlan_id  = "20"
  name     = "Camera"
  
}

resource "iosxe_vlan" "vlan30" {
  for_each = toset(var.switches)
  device   = each.key
  vlan_id  = "30"
  name     = "Guest"

}

resource "iosxe_interface_switchport" "interlink_a" {
  for_each            = toset(var.switches)
  device              = each.key
  type                = "GigabitEthernet"
  name                = "1/0/2"
  mode_trunk          = true
  trunk_allowed_vlans = "10,20,30"

  
}

resource "iosxe_interface_switchport" "interlink_b" {
  for_each            = toset(var.switches)
  device              = each.key
  type                = "GigabitEthernet"
  name                = "1/0/3"
  mode_trunk          = true
  trunk_allowed_vlans = "10,20,30"


}

#resource "iosxe_interface_switchport" "uplink" {
  #for_each    = toset(var.switches)
  #device      = each.key
  #type        = "GigabitEthernet"
  #name        = "1/0/1"
  #mode_access = true
  #access_vlan = "10"
#}