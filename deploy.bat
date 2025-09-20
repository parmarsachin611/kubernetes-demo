@echo off
setlocal

:: -------------------------
:: Configuration
:: -------------------------
set NAME=kubernetes-demo-api
set USERNAME=sachinp0611
set IMAGE=%USERNAME%/%NAME%:latest
set DEPLOYMENT_FILE=k8s\deployment.yaml
set SERVICE_FILE=k8s\service.yaml

:: -------------------------
:: Build and push Docker image
:: -------------------------
echo.
echo ============================
echo Building Docker image...
echo ============================
docker build -t %IMAGE% .

echo.
echo ============================
echo Pushing image to Docker Hub...
echo ============================
docker push %IMAGE%

:: -------------------------
:: Apply Kubernetes manifests
:: -------------------------
echo.
echo ============================
echo Applying Kubernetes manifests...
echo ============================
kubectl apply -f %DEPLOYMENT_FILE%
kubectl apply -f %SERVICE_FILE%

:: -------------------------
:: Wait for deployment to be ready
:: -------------------------
echo.
echo Waiting for deployment to be ready...
kubectl rollout status deployment/%NAME%

:: -------------------------
:: Show pods and logs
:: -------------------------
echo.
echo Current pods status:
kubectl get pods

echo.
echo Showing last 20 lines of logs:
kubectl logs -l app=%NAME% --tail=20

:: -------------------------
:: Show services
:: -------------------------
echo.
echo Current services:
kubectl get services

:: -------------------------
:: Show Minikube service URL
:: -------------------------
echo.
echo Access your service via Minikube:
minikube service %NAME%-service --url

echo.
echo Deployment completed.
endlocal
