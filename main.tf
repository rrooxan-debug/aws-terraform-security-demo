terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}

resource "aws_vpc" "sec_vpc" {
  cidr_block = "10.0.0.0/16"
  enable_dns_hostnames = true

  tags = {
    Name = "tf-sec-vpc"
  }
}

resource "aws_subnet" "public_subnet" {
  vpc_id = aws_vpc.sec_vpc.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name = "tf-public-subnet"
  }
}

resource "aws_security_group" "sec_sg" {
  name = "tf-web-sec-sg"
  description = "Allow SSH and HTTPS via Terraform"
  vpc_id = aws_vpc.sec_vpc.id

  ingress {
    from_port = 443
    to_port = 443
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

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
}


On Sat, Aug 8, 2026, 10:39 AM Rooxan Rooxan <rrooxan@gmail.com> wrote:
Terraform IaC for AWS VPC, Subnet, S3 Bucket, and Security Group Firewall

On Sat, Aug 8, 2026, 10:16 AM Rooxan Rooxan <rrooxan@gmail.com> wrote:
terraform {
  required_providers {
    aws = {
      source = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "eu-north-1"
}

resource "aws_vpc" "sec_vpc" {
  cidr_block = "10.0.0.0/16"
  enable_dns_hostnames = true

  tags = {
    Name = "tf-sec-vpc"
  }
}

resource "aws_subnet" "public_subnet" {
  vpc_id = aws_vpc.sec_vpc.id
  cidr_block = "10.0.1.0/24"
  map_public_ip_on_launch = true

  tags = {
    Name = "tf-public-subnet"
  }
}

resource "aws_security_group" "sec_sg" {
  name = "tf-web-sec-sg"
  description = "Allow SSH and HTTPS via Terraform"
  vpc_id = aws_vpc.sec_vpc.id

  ingress {
    from_port = 443
    to_port = 443
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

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
}
