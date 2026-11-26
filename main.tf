terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "ap-south-1"
}
resource "aws_s3_bucket" "example" {
  bucket = "adinan-s3-bucket"

  tags = {
    Name        = "adinan-s3-bucket"
    Environment = "Dev"
  }
}

resource "aws_s3_object" "object" {
  bucket = "adinan-s3-bucket"
  key    = "index.html"
  source = "index.html"

  # The filemd5() function is available in Terraform 0.11.12 and later
  # For Terraform 0.11.11 and earlier, use the md5() function and the file() function:
  # etag = "${md5(file("path/to/file"))}"
  etag       = filemd5("index.html")
  depends_on = [aws_s3_bucket.example]
}
