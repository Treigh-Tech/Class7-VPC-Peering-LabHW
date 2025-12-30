resource "aws_instance" "web_server" {
  ami                         = "ami-04f9aa2b7c7091927"
  associate_public_ip_address = true
  instance_type               = "t3.micro"
  # key_name = 
  vpc_security_group_ids = [aws_security_group.web_app_sg2.id]
  subnet_id              = aws_subnet.public_a.id

  user_data = file("user_data.sh")

  tags = {
    Name = "web-server"
  }
}