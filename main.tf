provider "aws" { 
  region     = "ap-south-2" 
  access_key = var.aws_access_key
  secret_key = var.aws_secret_key
}

resource "aws_instance" "devops_nodes" {
  count         = 2
  ami           = "ami-070e5bd3ff10324f8" 
  instance_type = "t3.small"
  key_name      = "nodes"

  tags = { 
    Name = count.index == 0 ? "Jenkins-Server" : "K8s-Node" 
  }
}

output "node_public_ips" {
  description = "The public IP addresses of the devops nodes"
  value       = aws_instance.devops_nodes[*].public_ip
}