resource "aws_security_group" "allow_ssh" {
  #checkov:skip=CKV2_AWS_5:Security group is attached to bastion instance in production
  name        = "allow_ssh"
  description = "Allow SSH inbound traffic from single bastion IP"

  ingress {
    description = "SSH from single bastion IP"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["10.0.1.50/32"]
  }

  egress {
    description = "Allow outbound HTTPS to internal subnet"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["10.0.1.0/24"]
  }
}
