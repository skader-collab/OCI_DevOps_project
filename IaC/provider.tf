terraform {
  required_providers {
    oci = {
        source = "oracle/oci"
    }
  }
}
provider "oci" {
  #tenancy_ocid = var.tenancy_ocid
  #user_ocid = var.user_ocid
  #fingerprint = var.fingerprint
  #private_key_path = var.private_key_path
  region = var.region
}

resource "oci_core_virtual_network" "my_vcn" {
  compartment_id = var.compartment_ocid
  cidr_block     = var.vcn01_cidr_block
  display_name   = var.display_name
  dns_label      = var.dns_label
}