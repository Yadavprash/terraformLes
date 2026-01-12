resource "aws_security_group" "ssh" {
  name        = "terraform-ssh"
  description = "Allow SSH access"

  ingress {
    description = "SSH from anywhere"
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}


module "ec2" {
  source = "./modules/ec2"

  ami                = "ami-0f5ee92e2d63afc18"
  instance_type      = var.instance_type
  key_name           = var.key_name
  security_group_ids = [aws_security_group.ssh.id]
}