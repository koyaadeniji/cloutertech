data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd/ubuntu-jammy-22.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }

  owners = ["099720109477"] # Canonical
}


resource "aws_instance" "web" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  associate_public_ip_address = true
  key_name = "demokey"
  subnet_id = aws_subnet.public_sub.id 
  vpc_security_group_ids = [aws_security_group.main_sg.id]

  user_data = file("${path.module}/install.sh")


  tags = {
    Name = "HelloWorld"
  }
}

