From: "kjkent" <kjkent@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: imsprog 1.4.5
Date: Thu, 13 Feb 2025 04:34:39 +0000
Message-ID: <381650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381650
X-GitHub-Login: kjkent
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

- Include `imsprog` within `environment.systemPackages` for NixOS, using nixpkgs branch nixos-unstable.
- Run `nixos-rebuild switch`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

286344793

### Relevant log output

```console
error: hash mismatch in fixed-output derivation '/nix/store/ama5vz7n4ih11xyi7xpk595rkvzjwprl-source.drv':
         specified: sha256-6UWCcHHHkZsbrhew1fI/1KaGdjRK/mlq9Q72WnU1lbU=
            got:    sha256-ivDK/ERW44RiNLgFZC7SG+sL2ap27cbzRkKQ4r+R7QE=
error: 1 dependencies of derivation '/nix/store/xmjpdx92akvlv4cq1csv4sbjw0f3sjfg-imsprog-1.4.5.drv' failed to build
```

### Additional context

Error has been occurring since version bump to 1.4.5 by @r-ryantm here: https://github.com/NixOS/nixpkgs/commit/e706f49a8c287e50d9c05360dae2e4497bcff613 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.13.1-zen1, NixOS, 25.05 (Warbler), 25.05.20250208.a79cfe0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/j33wzkzndh41cyyy7i18bqm1srlv84cq-source`



### Notify maintainers

@wucke13 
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
GitHub: https://github.com/NixOS/nixpkgs/issues/381650
