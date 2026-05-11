resource "aws_instance" "ec2_instance" {
  ami           = "ami-091138d0f0d41ff90"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.sg.id]
  subnet_id = aws_subnet.public-subnet-1.id
  associate_public_ip_address = true
  key_name = "poojitha-key"

  tags = {
    Name = "aws_ec2_instance"
  }
}
