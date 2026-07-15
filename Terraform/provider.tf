terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.48.0"
    }
  }

  # Remote State Backend
  backend "s3" {
    bucket       = "joindevops-remote-state-093831816992-us-east-1-an"
    key          = "s3-demo.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true   # Native S3 state locking (Terraform 1.10+)
  }
}

# Configure AWS Provider
provider "aws" {
  region = "us-east-1"
}