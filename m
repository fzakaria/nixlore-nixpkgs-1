From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Workflow "Labels" fails with NPE
Date: Tue, 17 Jun 2025 18:43:13 +0000
Message-ID: <417627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/417627
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

The workflow failed in #357086 https://github.com/NixOS/nixpkgs/actions/runs/15714120733/job/44280732234?pr=357086#logs

### Steps to reproduce

I'd guess pushing the current contents of the PR

### Expected behaviour

workflow should not fail

### Screenshots

_No response_

### Relevant log output
```console
cutoff timestamp: 1970-01-01T00:00:00.000Z
PR #357086 - Last updated at: 2025-06-17T17:31:21Z
PR #357086 - URL: https://github.com/NixOS/nixpkgs/pull/357086
PR #357086 - Last eval run: 15714120733
PR #357086 - Artifact expires at: 2025-09-15T17:30:39Z
Downloading artifact '3347724880' from 'NixOS/nixpkgs'
Redirecting to blob download url: https://productionresultssa16.blob.core.windows.net/actions-results/2ca62348-e7c3-42f4-a1a7-99853665ef8b/workflow-job-run-d1e45e94-ad8d-5c9c-9e36-2a6d5421c3f0/artifacts/c271f2bb931810eef633f7c736d1dd934fbd6ed5f62ac8d8ea39ade811190622.zip
Starting download of artifact to: /home/runner/work/nixpkgs/nixpkgs/357086
SHA256 digest of downloaded artifact is c170e075d71e550eeea12a20df55a3973c1ae847c2c2804db69e477fda8a74d9
Artifact download completed successfully.
Error: Labeling PR #357086 failed.
TypeError: Cannot read properties of null (reading 'id')
    at eval (eval at callAsyncFunction (/home/runner/work/_actions/actions/github-script/60a0d83039c74a4aee543508d2ffcb1c3799cdea/dist/index.js:35424:16), <anonymous>:152:36)
    at Array.map (<anonymous>)
    at eval (eval at callAsyncFunction (/home/runner/work/_actions/actions/github-script/60a0d83039c74a4aee543508d2ffcb1c3799cdea/dist/index.js:35424:16), <anonymous>:152:10)
    at async Promise.allSettled (index 0)
    at async eval (eval at callAsyncFunction (/home/runner/work/_actions/actions/github-script/60a0d83039c74a4aee543508d2ffcb1c3799cdea/dist/index.js:35424:16), <anonymous>:189:2)
    at async main (/home/runner/work/_actions/actions/github-script/60a0d83039c74a4aee543508d2ffcb1c3799cdea/dist/index.js:35522:20)
Notice: Processed 1 PRs, made 5 API requests and downloaded 1 artifacts.
```
### Additional context

_No response_

### System metadata

N/A

### Notify maintainers

@wolfgangwalther @MattSturgeon  @philiptaron

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/417627
