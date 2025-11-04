resource "aws_instance" "this" {
  ami           = var.ami_id
  vpc_security_group_ids = var.sg_ids #mandatory
  instance_type = var.instance_type #mandatory
  tags = var.tags  #mandatory
}