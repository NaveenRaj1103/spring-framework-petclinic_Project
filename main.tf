provider "aws" {
  region = "ap-south-1"
}

resource "aws_instance" "app" {
  ami = "ami-0f5ee92e2d63afc18"
  instance_type = "t3.micro"
  key_name      = "webserver"

  tags = {
    Name = "app-server"
  }
}

resource "aws_instance" "db" {
  ami = "ami-0f5ee92e2d63afc18"
  instance_type = "t3.micro"
  key_name      = "webserver"

  tags = {
    Name = "db-server"
  }
}

output "app_ip" {
  value = aws_instance.app.public_ip
}

output "db_private_ip" {
  value = aws_instance.db.private_ip
}