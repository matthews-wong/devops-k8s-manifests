# Microservice Deployment Manifests

Kubernetes manifests for a lightweight, stateless HTTP echo service demonstrating secure deployment patterns, resource limits, and probes.

## Architecture

- **Deployment**: 2 replicas with rolling update strategy and resource quotas.
- **Service**: ClusterIP exposing port 8080.
- **ConfigMap**: Environment configuration for the echo service.
- **HPA**: HorizontalPodAutoscaler for scaling.
- **NetworkPolicy**: Strict network isolation.
- **PDB**: PodDisruptionBudget for availability.
- **Ingress**: External routing rules with TLS redirect.
- **ServiceMonitor**: Prometheus metrics scraping configuration.

## Usage

```bash
kubectl apply -f k8s/
```
