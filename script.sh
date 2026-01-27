ISSUER="https://keycloak:8443/realms/k8s"
CLIENT_ID="kubernetes"
CLUSTER="kind-kc"

kubectl config set-credentials oidc-admin \
  --exec-api-version=client.authentication.k8s.io/v1 \
  --exec-command=kubectl \
  --exec-arg=oidc-login --exec-arg=get-token \
  --exec-arg=--oidc-issuer-url=${ISSUER} \
  --exec-arg=--oidc-client-id=${CLIENT_ID}

kubectl config set-credentials oidc-dev \
  --exec-api-version=client.authentication.k8s.io/v1 \
  --exec-command=kubectl \
  --exec-arg=oidc-login --exec-arg=get-token \
  --exec-arg=--oidc-issuer-url=${ISSUER} \
  --exec-arg=--oidc-client-id=${CLIENT_ID}

kubectl config set-context kc-oidc-admin --cluster=${CLUSTER} --user=oidc-admin
kubectl config set-context kc-oidc-dev --cluster=${CLUSTER} --user=oidc-dev --namespace=team-a-dev
