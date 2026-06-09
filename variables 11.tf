############ Bucket name ##############
variable "bucket_name" {
  default ="Nansbucket"
  description = "Name of the s3 bucket"
  type = string
}

############ Tags ##############
variable "tags" {
  default ="nans"
  description = "Tags for the bucket"
  type = string
  }
