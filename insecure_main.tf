# Intentionally insecure Terraform for secure-check MVP testing.

resource "aws_s3_bucket" "public_bucket" {
  versioning {
    enabled = true
  }
  bucket = "my-public-bucket"
  acl    = "public-read"
}

resource "aws_security_group" "ssh_open" {
  name = "allow-ssh"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_iam_policy" "wildcard" {
  name = "wildcard-policy"
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = "*"
        Resource = "*"
      }
    ]
  })
}

resource "aws_ebs_volume" "unencrypted" {
  availability_zone = "us-east-1a"
  size              = 8
}
