From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python311Packages.mlxtend
Date: Mon, 11 Nov 2024 13:57:19 +0000
Message-ID: <355213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/355213
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build `nix-shell`

### Build log
```
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
Running phase: pythonRemoveBinBytecodePhase
Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Running phase: pytestCheckPhase
Executing pytestCheckPhase
Disabled tests path "mlxtend/image" does not exist. Aborting
error: builder for '/nix/store/dq2yx0m8yk4hzp0070nqz7sazigmh6w4-python3.11-mlxtend-0.23.1.drv' failed with exit code 1;
       last 25 log lines:
       > Executing pypaInstallPhase
       > Successfully installed mlxtend-0.23.1-py3-none-any.whl
       > Finished executing pypaInstallPhase
       > Running phase: pythonOutputDistPhase
       > Executing pythonOutputDistPhase
       > Finished executing pythonOutputDistPhase
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/qv75xikml33hyhp82mliidcb421g10b4-python3.11-mlxtend-0.23.1
       > checking for references to /build/ in /nix/store/qv75xikml33hyhp82mliidcb421g10b4-python3.11-mlxtend-0.23.1...
       > patching script interpreter paths in /nix/store/qv75xikml33hyhp82mliidcb421g10b4-python3.11-mlxtend-0.23.1
       > stripping (with command strip and flags -S -p) in  /nix/store/qv75xikml33hyhp82mliidcb421g10b4-python3.11-mlxtend-0.23.1/lib
       > shrinking RPATHs of ELF executables and libraries in /nix/store/g81a66jn86g07z780fh6aldc2hg4r8ya-python3.11-mlxtend-0.23.1-dist
       > checking for references to /build/ in /nix/store/g81a66jn86g07z780fh6aldc2hg4r8ya-python3.11-mlxtend-0.23.1-dist...
       > patching script interpreter paths in /nix/store/g81a66jn86g07z780fh6aldc2hg4r8ya-python3.11-mlxtend-0.23.1-dist
       > Executing pythonRemoveTestsDir
       > Finished executing pythonRemoveTestsDir
       > Running phase: installCheckPhase
       > no Makefile or custom installCheckPhase, doing nothing
       > Running phase: pythonCatchConflictsPhase
       > Running phase: pythonRemoveBinBytecodePhase
       > Running phase: pythonImportsCheckPhase
       > Executing pythonImportsCheckPhase
       > Running phase: pytestCheckPhase
       > Executing pytestCheckPhase
       > Disabled tests path "mlxtend/image" does not exist. Aborting
       For full logs, run 'nix log /nix/store/dq2yx0m8yk4hzp0070nqz7sazigmh6w4-python3.11-mlxtend-0.23.1.drv'.
error: 1 dependencies of derivation '/nix/store/5kf9vik5xk4phqipck9wkfabsdzsin0g-python3-3.11.10-env.drv' failed to build
```
### Additional context

That's the `shell.nix` used to install `mlxtend`:

### Notify maintainers

### Metadata
```sh
- system: `"x86_64-linux"`
 - host os: `Linux 6.8.12-valve5, NixOS, 24.11 (Vicuna), 24.11pre705705.76612b17c0ce`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/355213
