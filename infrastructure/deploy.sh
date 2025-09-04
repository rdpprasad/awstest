#!/bin/bash

# Configuration
STACK_NAME="prototype-stack"
REGION=$(cat ../config/aws-config.json | jq -r .region)
TEMPLATE_FILE="ecs-cluster.yml"

# Validate template
echo "Validating CloudFormation template..."
aws cloudformation validate-template \
    --template-body file://$TEMPLATE_FILE \
    --region $REGION

if [ $? -ne 0 ]; then
    echo "Template validation failed!"
    exit 1
fi

# Create/Update stack
echo "Deploying infrastructure stack..."
aws cloudformation deploy \
    --template-file $TEMPLATE_FILE \
    --stack-name $STACK_NAME \
    --region $REGION \
    --capabilities CAPABILITY_IAM \
    --parameter-overrides \
        EnvironmentName=prototype \
        ContainerPort=3000 \
        ContainerCpu=256 \
        ContainerMemory=512

if [ $? -ne 0 ]; then
    echo "Stack deployment failed!"
    exit 1
fi

# Get stack outputs
echo "Fetching stack outputs..."
aws cloudformation describe-stacks \
    --stack-name $STACK_NAME \
    --region $REGION \
    --query 'Stacks[0].Outputs' \
    --output table

echo "Infrastructure deployment complete!"