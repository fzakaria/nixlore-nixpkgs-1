From: "iLikeToCode" <iLikeToCode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: solidpython2: Git submodules not fetched
Date: Wed, 05 Mar 2025 11:14:16 +0000
Message-ID: <387271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/387271
X-GitHub-Login: iLikeToCode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Previous Stable (24.05)

### Describe the bug

(I know it says I should upgrade, but the package file doesn't have fetchSubmodules enabled so version isn't the issue)

SolidPython2 has certain extensions that are git modules, and they are not fetched

### Steps to reproduce

Install python.withPackages with solidpython2, import solid2 into a python file and try use some of the functions in the BOSL2 library, the code runs fine, but the exported openscad file errors that it can't find the bosl2 files.

### Expected behaviour

Nix should pull the gitmodules of solidpython

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

[will add in the next 2 hours, do not have access to the test machine right now]

### Notify maintainers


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
GitHub: https://github.com/NixOS/nixpkgs/issues/387271
