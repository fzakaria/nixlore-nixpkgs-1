From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Workflow "Label PR" fails for old PRs ("Artifact has expired")
Date: Sat, 14 Jun 2025 15:30:45 +0000
Message-ID: <416719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/416719
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Describe the bug

After reviewing #376541, the workflow run for labeling failed https://github.com/NixOS/nixpkgs/actions/runs/15653396188/job/44101160265

### Steps to reproduce

Review an old PR where the Eval results expired.

### Expected behaviour

not sure, maybe it should re-trigger eval?

### Screenshots

_No response_

### Relevant log output

```
Fetching artifact list for workflow run 12959384725 in repository NixOS/nixpkgs
Found 7 artifact(s)
Filtering artifacts by pattern 'comparison'
Preparing to download the following artifacts:
- comparison (ID: 2483835569, Size: 741)
Downloading artifact '2483835569' from 'NixOS/nixpkgs'
Error: Unable to download artifact(s): Artifact has expired
```

### Additional context

The new workflow was added in #415259

### System metadata

N/A

### Notify maintainers

@wolfgangwalther @MattSturgeon @philiptaron 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/416719
