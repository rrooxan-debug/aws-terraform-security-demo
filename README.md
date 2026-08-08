# AWS Secure Network Infrastructure via Terraform (IaC)

## Overview
This project deploys a secure Amazon Web Services (AWS) network infrastructure using Terraform (Infrastructure as Code). It sets up a dedicated Virtual Private Cloud (VPC), a public subnet for hosted resources, and strict Security Group rules to restrict unauthorized traffic.

## Architecture & Resources Deployed
* **AWS VPC (`tf-sec-vpc`):** Isolated custom network configured with CIDR block `10.0.0.0/16`.
* **Public Subnet (`tf-public-subnet`):** Configured with CIDR block `10.0.1.0/24` for public-facing assets.
* **Security Group (`tf-web-sec-sg`):** Stateful firewall permitting inbound traffic exclusively on:
  * **Port 443 (HTTPS):** Secure Web Traffic
  * **Port 22 (SSH):** Secure Administration Access

## Prerequisites
* [Terraform CLI](https://www.terraform.io/)
* [AWS CLI](https://aws.amazon.com/cli/) configured with appropriate IAM access.

## Deployment Steps
1. **Initialize Working Directory:**
   ```bash
   terraform init
   review executaion plan BASH terraform plan
   Deploy infrastructure  bash terraform apply
   CLEANUP destroy/resoutces   bash terraform destroy
