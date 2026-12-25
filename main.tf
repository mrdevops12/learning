terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {}

resource "aws_s3_bucket" "learning" {
  bucket = "learning-296222413836-bucket"

  tags = {
    Name = "learning-bucket"
  }
}

output "bucket_name" {
  value = aws_s3_bucket.learning.bucket
}
