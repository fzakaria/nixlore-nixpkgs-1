From: "lwb-2021" <lwb-2021@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: devenv
Date: Thu, 26 Jun 2025 07:14:21 +0000
Message-ID: <420134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/420134
X-GitHub-Login: lwb-2021
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

build devenv

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/301206569

### Relevant log output

```console
error: builder for '/nix/store/h9h2g7f7gp9vxv2f268lihb5r3f5hk92-nix-2.24-devenv.drv' failed with exit code 1;
       last 25 log lines:
       > source root is source
       > Running phase: patchPhase
       > applying patch /nix/store/3bal0hf39zp5p75xz45gihanq9493cvb-ghsa-g948-229j-48j3-2.24.patch
       > patching file src/libstore/local-store.cc
       > Hunk NixOS/nixpkgs#1 succeeded at 176 (offset -11 lines).
       > Hunk NixOS/nixpkgs#2 FAILED at 345.
       > Hunk NixOS/nixpkgs#3 succeeded at 375 (offset -19 lines).
       > 1 out of 3 hunks FAILED -- saving rejects to file src/libstore/local-store.cc.rej
       > patching file src/libstore/unix/build/local-derivation-goal.cc
       > Hunk NixOS/nixpkgs#1 succeeded at 521 (offset -5 lines).
       > Hunk NixOS/nixpkgs#2 succeeded at 1112 (offset -5 lines).
       > Hunk NixOS/nixpkgs#3 succeeded at 1217 (offset -5 lines).
       > Hunk NixOS/nixpkgs#4 succeeded at 1724 (offset -9 lines).
       > Hunk NixOS/nixpkgs#5 succeeded at 3012 (offset -15 lines).
       > patching file src/libstore/unix/build/local-derivation-goal.hh
       > patching file src/libutil/file-system.cc
       > Hunk NixOS/nixpkgs#1 succeeded at 250 (offset 3 lines).
       > Hunk NixOS/nixpkgs#2 succeeded at 260 (offset 3 lines).
       > Hunk NixOS/nixpkgs#3 succeeded at 306 (offset 3 lines).
       > Hunk NixOS/nixpkgs#4 succeeded at 328 (offset 3 lines).
       > Hunk NixOS/nixpkgs#5 succeeded at 370 (offset 3 lines).
       > Hunk NixOS/nixpkgs#6 succeeded at 382 (offset 3 lines).
       > Hunk NixOS/nixpkgs#7 succeeded at 400 (offset 3 lines).
       > patching file src/libutil/file-system.hh
       > Hunk NixOS/nixpkgs#1 succeeded at 126 (offset -22 lines).
       For full logs, run:
         nix log /nix/store/h9h2g7f7gp9vxv2f268lihb5r3f5hk92-nix-2.24-devenv.drv
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.15.2-zen1, NixOS, 25.11 (Xantusia), 25.11.20250619.08f2208`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.28.3`
 - nixpkgs: `/nix/store/caflilr6s25zpmanjayzp91nkc711b98-nixpkgs/nixpkgs`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/420134
