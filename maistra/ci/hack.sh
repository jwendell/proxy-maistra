GCS_PROJECT=${GCS_PROJECT:-maistra-prow-testing}
ARTIFACTS_GCS_PATH=${ARTIFACTS_GCS_PATH:-gs://maistra-prow-testing/proxy}
SHA=jwendell1

gcloud auth activate-service-account --key-file=/home/jwendell/secrets/prow/gcs-credentials.json
gcloud config set project "${GCS_PROJECT}"


# Envoy
docker cp proxy:/work/bazel-bin/src/envoy/envoy_tar.tar.gz .
gsutil cp envoy_tar.tar.gz "${ARTIFACTS_GCS_PATH}/envoy-alpha-${SHA}.tar.gz"
gsutil cp "${ARTIFACTS_GCS_PATH}/envoy-alpha-${SHA}.tar.gz" "${ARTIFACTS_GCS_PATH}/envoy-centos-alpha-${SHA}.tar.gz"

# WASM extensions
docker cp proxy:/work/bazel-bin/extensions/stats.wasm .
docker cp proxy:/work/bazel-bin/extensions/stats.compiled.wasm .
gsutil cp stats.wasm "${ARTIFACTS_GCS_PATH}/stats-${SHA}.wasm"
gsutil cp stats.compiled.wasm "${ARTIFACTS_GCS_PATH}/stats-${SHA}.compiled.wasm"

docker cp proxy:/work/bazel-bin/extensions/metadata_exchange.wasm .
docker cp proxy:/work/bazel-bin/extensions/metadata_exchange.compiled.wasm .
gsutil cp metadata_exchange.wasm "${ARTIFACTS_GCS_PATH}/metadata_exchange-${SHA}.wasm"
gsutil cp metadata_exchange.compiled.wasm "${ARTIFACTS_GCS_PATH}/metadata_exchange-${SHA}.compiled.wasm"

docker cp proxy:/work/bazel-bin/extensions/attributegen.wasm .
docker cp proxy:/work/bazel-bin/extensions/attributegen.compiled.wasm .
gsutil cp attributegen.wasm "${ARTIFACTS_GCS_PATH}/attributegen-${SHA}.wasm"
gsutil cp attributegen.compiled.wasm "${ARTIFACTS_GCS_PATH}/attributegen-${SHA}.compiled.wasm"
