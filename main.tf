terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.40.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "aws_iam_user" "shreya" {
    name = "shreya"
}

resource "aws_iam_group" "developers" {
    name = "developers"
}

resource "aws_iam_user_group_membership" "shreya_developers" {
    user = aws_iam_user.shreya.name
    groups = [aws_iam_group.developers.name]
}
