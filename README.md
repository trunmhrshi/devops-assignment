# DevOps Engineer Take-Home Assignment

## Overview
This project demonstrates an end-to-end CI/CD pipeline that deploys a FastAPI application to a Kubernetes cluster running in Azure, with monitoring and observability.

## Steps to Run

### 1. Clone Repo
```bash
git clone https://github.com/<your-username>/devops-assignment.git
cd devops-assignment
```

### 2. Run Locally
```bash
pip install -r requirements.txt
uvicorn app.main:app --reload --host 0.0.0.0 --port 8080
curl http://localhost:8080/health
```

### 3. GitHub Actions CI/CD
- Push code to `main` branch to trigger CI/CD pipeline.
- Pipeline runs lint, tests, builds Docker image, and pushes to GitHub Container Registry.

### 4. Terraform Infra
```bash
cd terraform
terraform init
terraform apply -auto-approve
```

This provisions Azure VM + installs Docker, kubectl, Helm, Kind.

### 5. Kubernetes Deployment
```bash
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl apply -f k8s/ingress.yaml
```

### 6. Monitoring
- Install Prometheus & Grafana via Helm charts.
- Access Grafana dashboard to monitor CPU/Memory of pods.

## Repo Structure
- `app/`: FastAPI app
- `tests/`: Pytest test cases
- `Dockerfile`: Multi-stage Docker build
- `.github/workflows/ci.yml`: GitHub Actions pipeline
- `terraform/`: IaC for Azure resources
- `k8s/`: Deployment, Service, Ingress YAMLs
- `scripts/`: VM setup script

## Deliverables
- CI/CD pipeline with lint, test, build, push
- Terraform infrastructure setup
- Kubernetes deployment + ingress
- Monitoring via Prometheus & Grafana
