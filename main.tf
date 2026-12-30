# Note that bulk creating all the nodes at once brings a problem in regards to the timing of a VM's creation
# and the assignment of a DHCP IP. A VM may accidentally target a DHCP IP that is assigned to the unintended target
# and provision the wrong machine with the wrong labels and taints (i.e making a worker node a control plane node)
# I haven't figured out a way around this yet, but for now its best to just make each node 1 by 1 to be safe.

# module "pihole_dns_server_2" {
#   source                    = "./modules/standard-vms/lxc-container"
#   name                      = "pihole02"
#   target_node               = "shizuru"
#   clone_storage             = "local"
#   template_vmid             = "109"
#   ssh_private_key           = var.ssh_private_key
#   ip_address                = "10.1.1.31"
#   cpu_cores                 = 1
#   memory                    = 256
#   root_disk_size            = 12
#   create_dns_record         = false
#   run_standard_provisioning = false
# }

module "ark_ascended" {
  source                  = "./modules/standard-vms/debian-vm"
  name                    = "ark-ascended"
  target_node             = "nia"
  clone_storage           = "local-lvm"
  ip_address              = "10.1.1.30"
  gateway_address         = "10.1.1.1"
  cpu_cores               = 8
  memory                  = (16 * 1024)
  cloudinit_configuration = file("./vm_userdata/ark-ascended.yaml")
  create_dns_record       = true
  cloudflare_zone_id      = var.cloudflare_zone_id
}

module "palworld_1" {
  source                  = "./modules/standard-vms/debian-vm"
  name                    = "palworld-1"
  target_node             = "shizuru"
  clone_storage           = "local-lvm"
  ip_address              = "10.1.1.32"
  gateway_address         = "10.1.1.1"
  cpu_cores               = 6
  memory                  = (16 * 1024)
  cloudinit_configuration = file("./vm_userdata/palworld.yaml")
  create_dns_record       = true
  cloudflare_zone_id      = var.cloudflare_zone_id
}
module "cap10mc" {
  source                  = "./modules/standard-vms/debian-vm"
  name                    = "cap10mc"
  target_node             = "shizuru"
  clone_storage           = "pve"
  ip_address              = "10.1.1.36"
  gateway_address         = "10.1.1.1"
  cpu_cores               = 4
  memory                  = (10 * 1024)
  cloudinit_configuration = file("./vm_userdata/minecraft.yaml")
  create_dns_record       = true
  cloudflare_zone_id      = var.cloudflare_zone_id
}

module "nikkomc" {
  source                  = "./modules/standard-vms/debian-vm"
  name                    = "nikkomc"
  target_node             = "shizuru"
  clone_storage           = "local-lvm"
  ip_address              = "10.1.1.37"
  gateway_address         = "10.1.1.1"
  cpu_cores               = 4
  memory                  = (16 * 1024)
  cloudinit_configuration = file("./vm_userdata/minecraft2.yaml")
  create_dns_record       = true
  cloudflare_zone_id      = var.cloudflare_zone_id
}


module "vrising" {
  source                  = "./modules/standard-vms/debian-vm"
  name                    = "vrising"
  target_node             = "shizuru"
  clone_storage           = "local-lvm"
  ip_address              = "10.1.1.11"
  gateway_address         = "10.1.1.1"
  cpu_cores               = 4
  memory                  = (12 * 1024)
  cloudinit_configuration = file("./vm_userdata/v-rising.yaml")
  create_dns_record       = true
  cloudflare_zone_id      = var.cloudflare_zone_id
}
module "rust" {
  source                  = "./modules/standard-vms/debian-vm"
  name                    = "rust"
  target_node             = "shizuru"
  clone_storage           = "local-lvm"
  ip_address              = "10.1.1.12"
  gateway_address         = "10.1.1.1"
  cpu_cores               = 6
  memory                  = (16 * 1024)
  cloudinit_configuration = file("./vm_userdata/v-rising.yaml")
  create_dns_record       = true
  cloudflare_zone_id      = var.cloudflare_zone_id
}

module "weechaw2" {
  source                  = "./modules/standard-vms/debian-vm"
  name                    = "weechaw2"
  target_node             = "shizuru"
  clone_storage           = "local-lvm"
  ip_address              = "10.1.1.18"
  gateway_address         = "10.1.1.1"
  cpu_cores               = 2
  memory                  = (2 * 1024)
  cloudinit_configuration = file("./vm_userdata/weechaw.yaml")
  create_dns_record       = true
  cloudflare_zone_id      = var.cloudflare_zone_id
}

module "teslamate" {
  source                  = "./modules/standard-vms/debian-vm"
  name                    = "teslamate"
  target_node             = "lefi"
  clone_storage           = "local-lvm"
  ip_address              = "10.1.1.38"
  gateway_address         = "10.1.1.1"
  cpu_cores               = 2
  memory                  = (4 * 1024)
  cloudinit_configuration = file("./vm_userdata/teslamate.yaml")
  create_dns_record       = true
  cloudflare_zone_id      = var.cloudflare_zone_id
}

module "homeassistant" {
  source                  = "./modules/standard-vms/debian-vm"
  name                    = "homeassistant"
  target_node             = "lefi"
  clone_storage           = "local-lvm"
  ip_address              = "10.1.1.39"
  gateway_address         = "10.1.1.1"
  cpu_cores               = 2
  memory                  = (4 * 1024)
  cloudinit_configuration = file("./vm_userdata/homeassistant.yaml")
  create_dns_record       = true
  cloudflare_zone_id      = var.cloudflare_zone_id
}

module "home_assistant_dns_alias" {
  source        = "./modules/cloudflare_dns_record"
  zone_id       = var.cloudflare_zone_id
  record_name   = "ha.labs"
  record_target = "10.1.1.39"
}

module "arcadepc_dns" {
  source        = "./modules/cloudflare_dns_record"
  zone_id       = var.cloudflare_zone_id
  record_name   = "7sref"
  record_target = "10.1.1.24"
}

module "hakiosk_dns" {
  source        = "./modules/cloudflare_dns_record"
  zone_id       = var.cloudflare_zone_id
  record_name   = "hakiosk"
  record_target = "10.10.1.9"
}

module "aimecardweb" {
  source                  = "./modules/standard-vms/debian-vm"
  name                    = "aimecardweb"
  target_node             = "shizuru"
  clone_storage           = "local-lvm"
  ip_address              = "10.1.1.41"
  gateway_address         = "10.1.1.1"
  cpu_cores               = 1
  memory                  = (2 * 1024)
  cloudinit_configuration = file("./vm_userdata/aimecardweb.yaml")
  create_dns_record       = true
  cloudflare_zone_id      = var.cloudflare_zone_id
}

module "aimecardweb_alt_dns" {
  source        = "./modules/cloudflare_dns_record"
  zone_id       = var.cloudflare_zone_id
  record_name   = "cardin"
  record_target = "10.1.1.41"
}

module "jellyfin" {
  source                  = "./modules/standard-vms/debian-vm"
  name                    = "jellyfin"
  target_node             = "tear"
  clone_storage           = "local-lvm"
  ip_address              = "10.1.1.42"
  gateway_address         = "10.1.1.1"
  cpu_cores               = 4
  memory                  = (8 * 1024)
  cloudinit_configuration = file("./vm_userdata/jellyfin.yaml")
  create_dns_record       = true
  cloudflare_zone_id      = var.cloudflare_zone_id
}
module "astroneer" {
  source                  = "./modules/standard-vms/debian-vm"
  name                    = "astroneer"
  target_node             = "shizuru"
  clone_storage           = "local-lvm"
  ip_address              = "10.1.1.44"
  gateway_address         = "10.1.1.1"
  cpu_cores               = 4
  memory                  = (8 * 1024)
  cloudinit_configuration = file("./vm_userdata/astroneer.yaml")
  create_dns_record       = true
  cloudflare_zone_id      = var.cloudflare_zone_id
}
