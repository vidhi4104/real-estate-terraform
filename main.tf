provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "realestate_server" {
  ami           = "ami-0f58b397bc5c1f2e8"
  instance_type = "t3.micro"
  key_name      = "realestate"

  tags = {
    Name = "RealEstate-Terraform-Server"
  }
  user_data = <<EOF
#!/bin/bash

sudo apt-get update -y

sudo apt-get install -y docker.io
sudo systemctl start docker
sudo systemctl enable docker

sudo usermod -aG docker ubuntu

sudo apt-get install -y docker-compose
sudo apt-get install -y git

cd /home/ubuntu

git clone https://github.com/vidhi4104/real-estate-fullstack.git

cd real-estate-fullstack

sudo docker-compose up -d

EOF
}
