# AWS Prototype Template - Container Edition

A template repository for quickly starting containerized prototypes on AWS using GitHub Actions for CI/CD.

## Features

- Automated container builds and deployments using GitHub Actions
- AWS ECS (Elastic Container Service) infrastructure setup
- Example application with basic monitoring
- Cost-optimized configuration for prototyping

## Quick Start

1. **Fork this repository**
   Click the "Use this template" button to create a new repository from this template.

2. **Configure AWS Credentials**
   
   Add the following secrets to your GitHub repository:
   - `AWS_ACCESS_KEY_ID`: Your AWS access key
   - `AWS_SECRET_ACCESS_KEY`: Your AWS secret key
   
   The IAM user needs permissions for:
   - Amazon ECR (container registry)
   - Amazon ECS (container orchestration)
   - CloudWatch (logging/monitoring)

3. **Update Configuration**
   
   Edit `config/aws-config.json` with your settings:
   ```json
   {
     "region": "ap-southeast-2",
     "clusterName": "your-prototype-cluster",
     "serviceName": "your-prototype-service"
   }
   ```

4. **Deploy Your Application**
   
   Push changes to the `main` branch to trigger automatic deployment:
   ```bash
   git add .
   git commit -m "Initial prototype setup"
   git push origin main
   ```

## Directory Structure

```
.
├── .github/
│   └── workflows/          # GitHub Actions workflow files
├── app/                    # Application source code
├── config/                 # AWS and application configuration
├── infrastructure/         # AWS infrastructure templates
└── docker/                # Docker configurations
```

## Local Development

1. **Build the container locally**
   ```bash
   docker build -t prototype-app .
   ```

2. **Run the container**
   ```bash
   docker run -p 3000:3000 prototype-app
   ```

3. **Access the application**
   Open http://localhost:3000

## Monitoring & Logs

- Application logs are available in CloudWatch Logs
- Basic metrics are available in CloudWatch Metrics
- Container insights are enabled by default

## Cost Management

This template is optimized for prototyping with:
- Minimal ECS task size (0.25 vCPU, 0.5GB RAM)
- Spot instances for cost reduction
- Automatic scaling down during inactive periods
- Estimated cost: $10-20/month for typical prototype usage

## Support

For issues and feature requests, please use the GitHub issue tracker.