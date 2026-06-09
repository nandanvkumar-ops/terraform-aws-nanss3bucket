# Terraform configuration

resource "aws_s3_bucket" "bucket1" {
  bucket = var.bucket_name
    tags = var.tags
}


# HTTPS-only compliance policy
resource "aws_s3_bucket_policy" "https_only" {

  bucket = aws_s3_bucket.bucket1.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Sid       = "AllowHTTPSOnly"
        Effect    = "Deny"
        Principal = "*"

        Action = "s3:*"

        Resource = [
          aws_s3_bucket.bucket1.arn,
          "${aws_s3_bucket.bucket1.arn}/*"
        ]

        Condition = {
          Bool = {
            "aws:SecureTransport" = "false"
          }
        }
      }
    ]
  })
}
