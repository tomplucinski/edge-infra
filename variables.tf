variable "aws_region" {
  type        = string
  description = "AWS region to deploy the edge VM into."
}

variable "name" {
  type        = string
  description = "Name prefix for resources."
  default     = "edge-poc"
}

variable "vpc_id" {
  type        = string
  description = "Existing VPC ID."
}

variable "subnet_id" {
  type        = string
  description = "Existing public subnet ID for the POC VM."
}

variable "key_name" {
  type        = string
  description = "Existing EC2 key pair name for SSH."
}

variable "allowed_cidr_blocks" {
  type        = list(string)
  description = "CIDRs allowed to SSH and access Argo/k3s test ports. Use your home IP /32 for safety."
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type for the edge unit."
  default     = "t3.large"
}

variable "root_volume_size" {
  type        = number
  description = "Root volume size in GiB."
  default     = 40
}

variable "gitops_repo_url" {
  type        = string
  description = "Git repo URL containing your GitOps manifests. HTTPS public repo is easiest for first POC."
}

variable "gitops_repo_path" {
  type        = string
  description = "Path inside the GitOps repo for this edge site."
}

variable "gitops_target_revision" {
  type        = string
  description = "Git branch, tag, or commit to sync."
}