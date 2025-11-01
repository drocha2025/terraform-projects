resource "iosxe_cli" "save_running" {
  for_each = toset(var.switches)

  device = each.key

  cli = "write memory"

  depends_on = [
    iosxe_vlan.vlan10,
    iosxe_vlan.vlan20,
    iosxe_vlan.vlan30,
    iosxe_interface_switchport.interlink_a,
    iosxe_interface_switchport.interlink_b
  ]
}
