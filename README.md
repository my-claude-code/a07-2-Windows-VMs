# a07 — Two Windows Server 2022 VMs

Two Windows Server 2022 VMs in a single resource group, each in its own VNet and NSG (all open), with public IPs for RDP. Same region (Canada East).

## Architecture

```
rg-windows-vms (Canada East)
  ├── vnet-vm1 (10.0.0.0/16)  nsg-vm1 (all open)  pip-vm1  vm-windows1
  └── vnet-vm2 (10.1.0.0/16)  nsg-vm2 (all open)  pip-vm2  vm-windows2
```

## Deploy

```bash
git clone https://github.com/my-claude-code/a07-2-Windows-VMs.git
cd a07-2-Windows-VMs
cp terraform.tfvars.example terraform.tfvars
# add your subscription_id
terraform init
terraform apply
```

RDP to the output IPs — username `ivansto`, password `ClaudeCode2023!`.

## Variables

| Variable | Default | Description |
|---|---|---|
| `subscription_id` | — | Azure subscription ID (**required**) |
| `location` | `Canada East` | Azure region |
| `admin_username` | `ivansto` | VM admin username |
| `admin_password` | `ClaudeCode2023!` | VM admin password |
| `vm_size` | `Standard_B2s_v2` | VM size |

## Outputs

| Output | Description |
|---|---|
| `vm1_public_ip` | Public IP for VM1 |
| `vm2_public_ip` | Public IP for VM2 |

## Teardown

```bash
terraform destroy
```
