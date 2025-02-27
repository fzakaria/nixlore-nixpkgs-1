From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: pkgsLLVM.python312Packages.pygobject3
Date: Thu, 27 Feb 2025 03:21:51 +0000
Message-ID: <385460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/385460
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

1. Build `pkgsLLVM.python312Packages.pygobject3`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

N/A

### Relevant log output

```console
pygobject> shrinking /nix/store/zqc0srk1mrkd4vd9mxw90yxz355jav9f-python3.12-pygobject-3.50.0-aarch64-unknown-linux-gnu/lib/python3.12/site-packages/gi/_gi.cpython-312-aarch64-
linux-gnu.so
pygobject> checking for references to /build/ in /nix/store/zqc0srk1mrkd4vd9mxw90yxz355jav9f-python3.12-pygobject-3.50.0-aarch64-unknown-linux-gnu...
pygobject> patching script interpreter paths in /nix/store/zqc0srk1mrkd4vd9mxw90yxz355jav9f-python3.12-pygobject-3.50.0-aarch64-unknown-linux-gnu
pygobject> stripping (with command aarch64-unknown-linux-gnu-strip and flags -S -p) in  /nix/store/zqc0srk1mrkd4vd9mxw90yxz355jav9f-python3.12-pygobject-3.50.0-aarch64-unknown
-linux-gnu/lib
pygobject> shrinking RPATHs of ELF executables and libraries in /nix/store/29b3mph8jzjmgxrz44ypci63gcpnafcm-python3.12-pygobject-3.50.0-aarch64-unknown-linux-gnu-dev
pygobject> checking for references to /build/ in /nix/store/29b3mph8jzjmgxrz44ypci63gcpnafcm-python3.12-pygobject-3.50.0-aarch64-unknown-linux-gnu-dev...
pygobject> patching script interpreter paths in /nix/store/29b3mph8jzjmgxrz44ypci63gcpnafcm-python3.12-pygobject-3.50.0-aarch64-unknown-linux-gnu-dev
pygobject> stripping (with command aarch64-unknown-linux-gnu-strip and flags -S -p) in  /nix/store/29b3mph8jzjmgxrz44ypci63gcpnafcm-python3.12-pygobject-3.50.0-aarch64-unknown
-linux-gnu-dev/lib
pygobject> Executing pythonRemoveTestsDir
pygobject> Finished executing pythonRemoveTestsDir
pygobject> Running phase: installCheckPhase
pygobject> no Makefile or custom installCheckPhase, doing nothing
pygobject> Running phase: pythonRemoveBinBytecodePhase
error: output '/nix/store/zqc0srk1mrkd4vd9mxw90yxz355jav9f-python3.12-pygobject-3.50.0-aarch64-unknown-linux-gnu' is not allowed to refer to the following paths:
         /nix/store/bm0zc89iq0aml2afkqq5j7sy0ax7cwp6-python3-3.12.9
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-linux"`
 - host os: `Linux 6.12.15, NixOS, 25.05 (Warbler), 25.05.20250219.f0d609c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.12`
 - nixpkgs: `/nix/store/s8jplygwghd8lazaa5rm8c6z32r5siyz-source`

### Notify maintainers

@jtojnar 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/385460
