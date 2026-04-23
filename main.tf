provider "aws" {
  region = "eu-west-2"
}

data "aws_vpc" "sal_vpc" {
  filter {
    name   = "tag:Name"
    values = ["sal-vpc"]
  }
}

data "aws_subnets" "sal_vpc_subnets" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.sal_vpc.id]
  }
}

resource "aws_instance" "example" {
  ami           = "ami-0c55b159cbfafe1d0"
  instance_type = "t2.micro"
  monitoring    = true
  subnet_id     = data.aws_subnets.sal_vpc_subnets.ids[0]

  root_block_device {
    encrypted = true
  }
}
