#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

kubectl apply -f "$ROOT/k8s"
kubectl rollout status deployment/mysql --timeout=180s
kubectl rollout status deployment/todo --timeout=180s

echo
kubectl get pods,svc,secret,configmap
echo
echo "UI: kubectl port-forward svc/todo 3000:3000"
echo "then open http://127.0.0.1:3000"
