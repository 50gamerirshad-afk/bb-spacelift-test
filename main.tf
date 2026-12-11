hcl
terraform {
  required_providers {
    null = { source = "hashicorp/null" }
  }
}

resource "null_resource" "bb" {
  triggers = { ts = timestamp() }
  provisioner "local-exec" {
    command = "echo bb-run-marker"
  }
}
