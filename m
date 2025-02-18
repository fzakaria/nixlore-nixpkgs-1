From: "ohbe1jacobi" <ohbe1jacobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bisq2: tor not installed error
Date: Tue, 18 Feb 2025 14:45:11 +0000
Message-ID: <383121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383121
X-GitHub-Login: ohbe1jacobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (24.11)

### Describe the bug

Package version 2.1.6 starts but presents an error stating that Tor is not installed.  Does Tor need to be a dependency of this package?

### Steps to reproduce

Add bisq2 to user packages, rebuild, launch bisq2

### Expected behaviour

Package starts and runs without error

### Screenshots

![Image](https://github.com/user-attachments/assets/32506d73-f0ef-4242-ba67-076f8d88c5c9)

### Relevant log output

```console
Bisq version: Version: v2.1.6 / Commit hash: 18aa632a4
Operating system: linux / x86_64 / 64 v.6.12.12-xanmod1
Error message:
An error occurred at initializing Bisq: bisq.network.tor.TorNotInstalledException.
```

### Additional context

_No response_

### System metadata

nix-shell -p nix-info --run "nix-info -m"

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.12-xanmod1, NixOS, 24.11 (Vicuna), 24.11.20250217.c618e28`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/mma8n3yfap91nw44hfcfyl18ffv5hl68-source`

### Notify maintainers

@emmanuelrosa 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/383121
