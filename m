From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: binutils-unwrapped-all-targets
Date: Thu, 03 Jul 2025 20:35:50 +0000
Message-ID: <422204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/422204
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

1. `nix-build -A binutils-unwrapped-all-targets` on aarch64-darwin

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/300306292

### Relevant log output

https://cache.nixos.org/log/i9z00lbsb9w8j5hd5zz135rf9hs6m0gb-binutils-2.44.drv

### Additional context

Reverting 437ad124ac972ba5ae75948c9f7a429d3138cf2d from https://github.com/NixOS/nixpkgs/pull/394294 results in a successful built

### System metadata

- system `"aarch64-darwin"`
- host os `Darwin 24.5.0, macOS 15.5`
- multi-user? `yes`
- sandbox: `relaxed`
- version: `nix-env (nix) 2.28.3`

### Notify maintainers

@Ericson2314 @lovesegfault (maintainers)

@alyssais (author of apparently problematic change)

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/422204
