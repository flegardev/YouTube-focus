# Docker

Build, test and export the browser extension ZIP:

```sh
docker build --target artifact --output type=local,dest=./dist .
```

Install the exported extension in Chromium according to the README. The container runs build-time tests. Browser integration tests use the repository's existing Playwright setup.
