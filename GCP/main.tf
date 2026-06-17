terraform {
 required_providers {
 google = {
 source = "hashicorp/google"
 version = "~> 6.0"
 }
 }
}

provider "google" {
 project = "project-b8e9b653-5f08-40d0-a6a"
 region = "asia-south1"
}

resource "google_compute_instance" "vm" {
 name = "github-vm"
 machine_type = "e2-micro"
 zone = "asia-south1-a"

 boot_disk {
 initialize_params {
 image = "debian-cloud/debian-12"
 }
 }

 network_interface {
 network = "default"

 access_config {
 }
 }
}

