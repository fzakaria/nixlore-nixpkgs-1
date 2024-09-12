From: "zoechi" <zoechi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: timescaledb 2.14.2
Date: Thu, 12 Sep 2024 15:54:30 +0000
Message-ID: <341408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/341408
X-GitHub-Login: zoechi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *X*

### Build log
```
error: builder for '/nix/store/7j4vpw2z4ab2p057lc6hvrjdnqwlzbac-timescaledb-2.14.2.drv' failed with exit code 1;
       last 10 log lines:
       > -- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN
       > -- Performing Test CC_SUPPORTS_VISIBILITY_HIDDEN - Success
       > -- Using compiler GNU
       > -- Could NOT find Git (missing: GIT_EXECUTABLE)
       > CMake Error at CMakeLists.txt:334 (message):
       >   Could not parse PostgreSQL version The real pg_config can be found in the
       >   -dev output.
       >
       >
       > -- Configuring incomplete, errors occurred!
       For full logs, run 'nix log /nix/store/7j4vpw2z4ab2p057lc6hvrjdnqwlzbac-timescaledb-2.14.2.drv'.
error: 1 dependencies of derivation '/nix/store/ni8z0gdnwdyspzskpl256jy724fx00l9-postgresql-and-plugins-15.8.drv' failed to build
error: 1 dependencies of derivation '/nix/store/shnrrda8mafzl4vma4wagdanlrk097ph-postgresql-and-plugins-15.8_fish-completions.drv' failed to build
error (ignored): error: cannot unlink '/var/tmp/nix-daemon/nix-build-tensorflow-2.13.0.drv-1/build/source/tensorflow/compiler/xla/python/tpu_driver': Directory not empty
error: 1 dependencies of derivation '/nix/store/nj7zvxvh0r0nllalh52f82i7ph4vasli-system-path.drv' failed to build
error: interrupted by the user
```
### Additional context

### Notify maintainers

@wolfgangwalther (I hope it's ok to tag you)

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.48, NixOS, 24.11 (Vicuna), 24.11.20240906.574d1ea`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - nixpkgs: `/nix/store/bd4fmzws6n5542khxbifbkr6nrygi232-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/341408
