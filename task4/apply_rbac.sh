#!/bin/sh
set -e
echo "Checking kubectl context..."
kubectl config current-context
echo "Creating namespaces if they do not exist..."
kubectl create namespace development \
  --dry-run=client -o yaml | kubectl apply -f -
kubectl create namespace secure-space \
  --dry-run=client -o yaml | kubectl apply -f -
echo "Applying roles..."
kubectl apply -f roles.yaml
echo "Applying role bindings..."
kubectl apply -f roles-binding.yaml