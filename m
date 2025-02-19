From: "jackwoodside" <jackwoodside@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geant4: Non-failing error on build, won't run
Date: Wed, 19 Feb 2025 23:30:12 +0000
Message-ID: <383503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383503
X-GitHub-Login: jackwoodside
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

During the build process, at the end it gives the error:
`bash: cd: /nix/store/i382zlah62ccz1dgjwnijaksnpddbyrv-geant4-11.2.2/bin/../share/Geant4/data: No such file or directory`

This also occurs on unstable. It will still finish building, and one of the executables `geant4-config` seems to run, but running the other executable `geant4.sh` gives the same error.

### Steps to reproduce

1. Run `nix-shell -p geant4`
2. Run `geant4-config`
3. Run `geant4.sh`

### Expected behaviour

The package should build without errors and then run.

### Screenshots

_No response_

### Relevant log output

```console

```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241123.0c58267`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/fnbr9s78sy4islw83vsaf0hgf88hih5v-source`

### Notify maintainers

@OmnipotentEntity @veprbl 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/383503
