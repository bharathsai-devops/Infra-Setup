terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "~> 6.0"
    }
  }

  backend "s3" {
    bucket         = "infra-setup-tfstate-654654229415"
    key            = "order-management/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "infra-setup-tf-locks"
    encrypt        = true
  }
}

provider "aws" {
  region = var.aws_region
}