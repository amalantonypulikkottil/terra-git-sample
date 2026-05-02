terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.42.0"
    }
  }
}

provider "aws" {
 region = "ap-south-2"
}

resource "aws_instance" "myserver" {
  ami           = "ami-04c74730fc7ccdc41"
  instance_type = "t3.nano"

  tags = {
    Name = "SampleServerDeploymentFromTerraformCloud" }
}
