data "aws_vpc" "example" {
  filter {
    name   = "tag:environment"
    values = ["dev"]
  }
}

data "aws_subnet" "name" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.example.id]

  }

}
variable "security_groupname" {
    description = "The name of the security group."
    type        = string
    default = "server-module-sg"
  
}

variable "security_group_description" {
    description = "The description of the security group."
    type        = string
    default = "Security group for server module"
  
}

variable "ssh_port" {
    description = "The port number for SSH access."
    type        = number
    default = 22
  
}

output "security_group_id" {
    description = "The ID of the security group created."
    value       = [aws_security_group.example.id]
  
}

variable "vpc_id" {
    description = "The ID of the VPC where the security group will be created."
    type        = string
 }

# ingress {
#         from_port   = var.ssh_port
#         to_port     = var.ssh_port
#         protocol    = "tcp"
#         cidr_blocks = ["0.0.0.0/0"]
  
#     }

# egress {
#         from_port   = 0
#         to_port     = 0
#         protocol    = "-1"
#         cidr_blocks = ["0.0.0.0/0"]
#     }
