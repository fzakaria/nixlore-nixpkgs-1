From: "dennisoderwald" <dennisoderwald@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: incus: Local documentation shows status code 404
Date: Fri, 14 Mar 2025 11:57:45 +0000
Message-ID: <389787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/389787
X-GitHub-Login: dennisoderwald
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Describe the bug

Links to the documentation are displayed in the Incus UI. The target is /documentation/. A 404 is returned here.

This works perfectly on Debian/Ubuntu installations.

### Steps to reproduce

Open Incus-UI and click on “Documentation” in the left navigation bar

### Expected behaviour

The local documentation should load and no status code 400 should be returned as an API response

### Screenshots

_No response_

### Relevant log output

```console
INFO   [2025-03-14T12:54:16+01:00] [incus-hostname] Sending top level 404       method=GET remote="127.0.0.1:28019" url=/documentation/
```

### Additional context

_No response_

### System metadata

-

### Notify maintainers

@adamcstephens @aanderse @jnsgruk @megheaiulian @mkg20001 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/389787
