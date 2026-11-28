# kubernetes

Todo UI and MySQL, converted from the [nodejs-mysql-demo-app](https://github.com/elisska/devops-helpers/tree/main/nodejs-mysql-demo-app) compose file into Kubernetes objects.

The compose service `app` is the Deployment `todo`. The compose service `mysql` is the Deployment `mysql`. The named volume `todo-mysql-data` is a PersistentVolumeClaim. Database name and host live in a ConfigMap. The MySQL user and password live in a Secret.

| Compose | Kubernetes |
| --- | --- |
| `app` (port 3000) | Deployment `todo`, Service `todo` (NodePort) |
| `mysql` (port 3306) | Deployment `mysql`, Service `mysql` (ClusterIP) |
| volume `todo-mysql-data` | PersistentVolumeClaim `todo-mysql-data` |
| `MYSQL_HOST`, `MYSQL_DB` | ConfigMap `todo-config` |
| `MYSQL_USER`, `MYSQL_PASSWORD` | Secret `todo-secret` |

## Run

Minikube and kubectl. The cluster in the lecture is started with `minikube start --driver=docker`.

```bash
minikube start --driver=docker
chmod +x scripts/apply.sh
./scripts/apply.sh
kubectl port-forward svc/todo 3000:3000
```

Open http://127.0.0.1:3000. The page title is Todo App. Adding an item writes a row through the Service `mysql`.

Objects to show for the homework:

```bash
kubectl get pods
kubectl get svc
kubectl get secret
kubectl get configmap
```

Remove the app:

```bash
kubectl delete -f k8s
```
