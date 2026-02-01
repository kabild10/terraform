provider "aws" {
  region = "ap-south-1"   # change region if needed
}

# Define EC2 instances
resource "aws_instance" "apache1" {
  ami           = "ami-019715e0d74f695be"
  instance_type = "t3.micro"
  vpc_security_group_ids = ["sg-027a3c30fae818626"]

  tags = {
    Name = "Apache-1"
  }
}

resource "aws_instance" "apache2" {
  ami           = "ami-019715e0d74f695be"
  instance_type = "t3.micro"
  vpc_security_group_ids = ["sg-027a3c30fae818626"]

  tags = {
    Name = "Apache-2"
  }
}

resource "aws_instance" "nginx1" {
  ami           = "ami-019715e0d74f695be"
  instance_type = "t3.micro"
  vpc_security_group_ids = ["sg-027a3c30fae818626"]

  tags = {
    Name = "Nginx-1"
  }
}

resource "aws_instance" "nginx2" {
  ami           = "ami-019715e0d74f695be"
  instance_type = "t3.micro"
  vpc_security_group_ids = ["sg-027a3c30fae818626"]

  tags = {
    Name = "Nginx-2"
  }
}

# Optional: Outputs
output "ec2_ids" {
  value = [
    aws_instance.apache1.id,
    aws_instance.apache2.id,
    aws_instance.nginx1.id,
    aws_instance.nginx2.id
  ]
}

output "ec2_public_ips" {
  value = [
    aws_instance.apache1.public_ip,
    aws_instance.apache2.public_ip,
    aws_instance.nginx1.public_ip,
    aws_instance.nginx2.public_ip
  ]
}
