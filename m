From: "frankplow" <frankplow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python312Packages.mlx
Date: Sun, 20 Oct 2024 10:25:26 +0000
Message-ID: <349991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/349991
X-GitHub-Login: frankplow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *python312Packages.mlx*

### Build log

```
building '/nix/store/3k44i7x4ankwdy9bmqwp3a7iai9fiqml-python3.12-mlx-0.15.1.drv'...
Sourcing python-remove-tests-dir-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing python-remove-bin-bytecode-hook.sh
Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
unpacking source archive /nix/store/bhqxxi8xbj6s0ihm9fkcmpj76an6jdxx-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/vmap_tests.cpp
Running phase: patchPhase
applying patch /nix/store/ng4rhriprg9plh77cs1dljk422624xcf-disable-accelerate.patch
patching file CMakeLists.txt
Hunk #1 FAILED at 104.
1 out of 1 hunk FAILED -- saving rejects to file CMakeLists.txt.rej
error: builder for '/nix/store/3k44i7x4ankwdy9bmqwp3a7iai9fiqml-python3.12-mlx-0.15.1.drv' failed with exit code 1;
       last 22 log lines:
       > Sourcing python-remove-tests-dir-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Sourcing python-remove-bin-bytecode-hook.sh
       > Sourcing pypa-build-hook
       > Using pypaBuildPhase
       > Sourcing python-runtime-deps-check-hook
       > Using pythonRuntimeDepsCheckHook
       > Sourcing pypa-install-hook
       > Using pypaInstallPhase
       > Sourcing python-imports-check-hook.sh
       > Using pythonImportsCheckPhase
       > Sourcing python-namespaces-hook
       > Sourcing python-catch-conflicts-hook.sh
       > Running phase: unpackPhase
       > unpacking source archive /nix/store/bhqxxi8xbj6s0ihm9fkcmpj76an6jdxx-source
       > source root is source
       > setting SOURCE_DATE_EPOCH to timestamp 315619200 of file source/tests/vmap_tests.cpp
       > Running phase: patchPhase
       > applying patch /nix/store/ng4rhriprg9plh77cs1dljk422624xcf-disable-accelerate.patch
       > patching file CMakeLists.txt
       > Hunk #1 FAILED at 104.
       > 1 out of 1 hunk FAILED -- saving rejects to file CMakeLists.txt.rej
       For full logs, run 'nix-store -l /nix/store/3k44i7x4ankwdy9bmqwp3a7iai9fiqml-python3.12-mlx-0.15.1.drv'.
error: 1 dependencies of derivation '/nix/store/bclii9bif2jcxwjlfsgzcfyzf7a4rlm7-python3-3.12.6-env.drv' failed to build
```

### Notify maintainers

@viraptor 


### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 23.6.0, macOS 14.6.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/349991
