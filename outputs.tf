output "vm1_public_ip" {
  description = "RDP to VM1 — mstsc /v:<ip>"
  value       = azurerm_public_ip.vm1.ip_address
}

output "vm2_public_ip" {
  description = "RDP to VM2 — mstsc /v:<ip>"
  value       = azurerm_public_ip.vm2.ip_address
}
