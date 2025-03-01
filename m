From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: servo
Date: Sat, 01 Mar 2025 13:21:50 +0000
Message-ID: <386088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/386088
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix-build '<nixpkgs>' -A servo`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/290783206

### Relevant log output
```console
error: hash mismatch in fixed-output derivation '/nix/store/j85bnbdcwx3sj9n15wgh1c18nq1qnhnr-source.drv':
        likely URL: https://github.com/servo/servo/archive/54b5c7b632ecb48f134b232ee1b9aa8bc8c286c0.tar.gz
         specified: sha256-MHxGL7NFa6+QexeBITy0WPcBLCO6NrnPOEBlJMF7iZA=
            got:    sha256-9eveHCX/v9/oYFQD7VldPAVrCNU8jviKZ3tguk6cwS4=
error: 1 dependencies of derivation '/nix/store/i24wkdldbklb0k7kb2z6c3pjk1sihgd7-servo-0-unstable-2025-02-20-vendor-staging.drv' failed to build
error: 1 dependencies of derivation '/nix/store/kz0lm236ml3z16c195fsncvnjrysp760-servo-0-unstable-2025-02-20.drv' failed to build
```
### Additional context

I'm not completely sure whether the Hydra failure is caused by the same hash mismatch.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.14.0-rc3, NixOS, 25.05 (Warbler), 25.05beta760502.6313551cd054`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.93.0-dev-pre99bc6867e891
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: [...]
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/2i9babc73y4gx3jrl5ij81spl942n1a8-lix-2.93.0-dev-pre99bc6867e891/share`
 - nixpkgs: `/nix/store/dwlg0ic4xyaaz6xl62ayap5402j1p2p8-source`

### Notify maintainers

@mweinelt @supinie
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
GitHub: https://github.com/NixOS/nixpkgs/issues/386088
