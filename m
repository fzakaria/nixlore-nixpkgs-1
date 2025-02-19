From: "mariemachtmiau" <mariemachtmiau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: surrealdb
Date: Wed, 19 Feb 2025 13:37:28 +0000
Message-ID: <383379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/383379
X-GitHub-Login: mariemachtmiau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix build github:nixos/nixpkgs/nixpkgs-unstable#surrealdb`

### Can Hydra reproduce this build failure?

Please select the Hydra Status.

(Hydra doesn't build surrealdb due to license)

### Link to Hydra build job

_No response_

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/48q5lk6sr3lrr9hwq5kvjkx6lk9ghc2l-surrealdb-2.2.0-vendor-staging.drv':
         specified: sha256-OXcQsDCiT3seMQhyKEKfC8pcd4MXwbql5+ZDGGkhPMI=
            got:    sha256-Y2KtlFmN/Lp33GEe3RP4zFzmld3vYnKA6T4+YIgbFBE=
```

### Additional context

cargoHash mismatch

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.7.11, #1-NixOS SMP Tue Mar 26 22:22:50 UTC 2024, noversion, nobuild`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.8`
 - nixpkgs: `not found`

### Notify maintainers

@sikmir 
@happysalada 
@siriobalmelli 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/383379
