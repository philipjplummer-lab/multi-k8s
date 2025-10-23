docker build -t philipjplummer/multi-client:latest -t philipjplummer/multi-client:$SHA -f ./client/Dockerfile ./client
docker build -t philipjplummer/multi-server:latest -t philipjplummer/multi-server:$SHA -f ./server/Dockerfile ./server
docker build -t philipjplummer/multi-worker:latest -t philipjplummer/multi-worker:$SHA -f ./worker/Dockerfile ./worker
docker push philipjplummer/multi-client:latest
docker push philipjplummer/multi-server:latest
docker push philipjplummer/multi-worker:latest
docker push philipjplummer/multi-client:$SHA
docker push philipjplummer/multi-server:$SHA
docker push philipjplummer/multi-worker:$SHA
kubectl apply -f k8s
kubectl set image deployments/server-deployment server=philipjplummer/multi-server
kubectl set image deployments/client-deployment client=philipjplummer/multi-client 
kubectl set image deployments/worker-deployment worker=philipjplummer/multi-worker 
