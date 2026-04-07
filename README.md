# Claude Container Example

From: https://www.datacamp.com/tutorial/claude-code-docker

```sh
docker build -t claude-container-example:latest .
```

```sh
docker run --rm  \
    -e CLAUDE_CODE_USE_VERTEX=$CLAUDE_CODE_USE_VERTEX \
    -e CLOUD_ML_REGION=$CLOUD_ML_REGION \
    -e ANTHROPIC_VERTEX_PROJECT_ID=$ANTHROPIC_VERTEX_PROJECT_ID \
    -e ANTHROPIC_MODEL=$ANTHROPIC_MODEL \
    -e ANTHROPIC_SMALL_FAST_MODEL=$ANTHROPIC_SMALL_FAST_MODEL \
    -e GOOGLE_APPLICATION_CREDENTIALS='/workspace/.config/gcloud/application_default_credentials.json' \
    -v ~/.config/gcloud/application_default_credentials.json:/workspace/.config/gcloud/application_default_credentials.json \
    -it claude-container-example:latest
```