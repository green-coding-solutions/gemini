## Usage

- Set your Gemini CLI API Key in a .env file

- $ docker compose up # will start container and install tooling and check out GCS repos
- $ docker exec -it -u node gemini-gemini-cli-1 bash
- $ gemini --approval-mode=yolo # Start the CLI skipping any approvals. We are in docker anyway :)

### Example Queries

```
$ docs
$ git checkout playwright
$ gemini
> "Look at this PR
  https://github.com/green-coding-solutions/documentation/pull/127/f
  iles - I want to have the playwright file that was created in this
  Pr rather be merged with the "measuring-websites.md" - please put
  it in there"
$ git diff > mypatch.diff
$ exit
$ docker exec gemini-gemini-cli-1 cat /home/node/green-coding/documentation/mypatch.diff | pbcopy

```

### Shortcuts

- Use `gmt` to get to the `/home/node/green-coding/green-metrics-tool` repo directory
- Use `docs` to get to the `/home/node/green-coding/documentation` repo directory
- Use `eco-ci` to get to the `/home/node/green-coding/eco-ci-energy-estimation` repo directory