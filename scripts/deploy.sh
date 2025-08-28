#!/bin/bash

echo "🚀 Deploying Motor Projects Infrastructure..."

# Check prerequisites
command -v docker >/dev/null 2>&1 || { echo "Docker is required"; exit 1; }
command -v kubectl >/dev/null 2>&1 || { echo "kubectl is required for K8s deployment"; exit 1; }

# Deploy with Docker Compose
echo "📦 Starting Docker services..."
docker-compose up -d

echo "✅ Infrastructure deployment complete!"
echo "🌐 Services available at:"
echo "   - Grafana: http://localhost:3001 (admin/admin123)"
echo "   - Prometheus: http://localhost:9090"
echo "   - Application: http://localhost"
