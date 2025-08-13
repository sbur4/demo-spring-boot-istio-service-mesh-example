1. Deploy with Linkerd
./gradlew build

2. Build and push your Docker image:

docker build -t your-registry/linkerd-demo:latest 
docker push your-registry/linkerd-demo:latest

3. Deploy to Kubernetes with Linkerd injection:
kubectl apply -f k8s-deployment.yaml
kubectl apply -f istio-virtualservice.yaml

4. Verify Istio Sidecar Injection
kubectl get pods -n <namespace>
# Should show 2/2 containers (app + Istio sidecar)