resource "aws_instance" "this" {
  ami           = "ami-0220d79f3f480ecf5"
  instance_type = "t3.micro"
  vpc_security_group_ids  = [aws_security_group.allow_tls.id]

  tags = {
    Name = "Terraform-demo"
  }
}

resource "aws_security_group" "allow_tls" {
  name = "allow-tls-1"
  description = "allow tls inbound and outbound traffic"
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "allow_tls_1"
  }
}