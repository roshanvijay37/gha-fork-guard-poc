# gha-fork-guard-poc (benign security-research PoC)

Minimal reproduction of a broken GitHub Actions fork guard (as seen in jax-ml/jax-tpu-embedding).
`.github/workflows/guard-poc.yml` guards a job with `if: github.event.repository.fork == false && ...`,
intending to stop fork PR code from running. Because `github.event.repository` is the **base** repo on a
`pull_request` event, the guard passes for fork PRs, and the job then runs `ci/poc_marker.sh` from the PR.

A fork PR that edits `ci/poc_marker.sh` to print a benign canary demonstrates that fork code executes despite
the guard. No secrets, no network, benign output only.
