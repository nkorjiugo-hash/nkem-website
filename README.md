# nkem-website

My personal website, hosted on AWS. I built every part myself to learn DevOps.

## What it runs on
- My own VPC: 2 public + 2 private subnets in 2 Availability Zones
- EC2 servers in an Auto Scaling group
- Application Load Balancer with HTTPS (ACM certificate)
- Route 53 for my domain

## Repo layout
- `site/` - the website (HTML, CSS, images)
- `infra/user-data.sh` - the script every server runs at first boot
- `docs/` - build log, cleanup log, architecture diagram

## Progress
- [x] Phase 0 - repo and site on my laptop
- [ ] Phase 1 - one server, the manual way
- [ ] Phase 2 - my own VPC
- [ ] Phase 3 - load balancer, private servers
- [ ] Phase 4 - Auto Scaling, changes through GitHub
- [ ] Phase 5 - my domain with HTTPS
- [ ] Phase 6 - photo in S3 with an IAM role
- [ ] Phase 7 - break it, fix it, show it