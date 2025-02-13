From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: lldb_14
Date: Thu, 13 Feb 2025 22:18:44 +0000
Message-ID: <381880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/381880
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.05)

### Steps to reproduce

`nix-shell -p lldb_14`

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

https://hydra.nixos.org/build/289601669

### Relevant log output

```console
...
-- Installing: /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb
-- Installing: /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/lib/liblldbIntelFeatures.so.14
-- Installing: /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/lib/liblldbIntelFeatures.so
-- Up-to-date: /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/lib/liblldbIntelFeatures.so.14
-- Up-to-date: /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/lib/liblldbIntelFeatures.so
-- Installing: /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-instr
-- Installing: /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-vscode
-- Installing: /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-server
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6
shrinking /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-argdumper
shrinking /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-instr
shrinking /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-vscode
shrinking /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-server
shrinking /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/.lldb-wrapped
checking for references to /build/ in /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6...
patching script interpreter paths in /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6
stripping (with command strip and flags -S -p) in  /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/658ygqrlwzfbxym9kayqmrfb21yb3ws8-lldb-14.0.6-dev
checking for references to /build/ in /nix/store/658ygqrlwzfbxym9kayqmrfb21yb3ws8-lldb-14.0.6-dev...
patching script interpreter paths in /nix/store/658ygqrlwzfbxym9kayqmrfb21yb3ws8-lldb-14.0.6-dev
shrinking RPATHs of ELF executables and libraries in /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib
shrinking /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/lib/liblldb.so.14.0.6
shrinking /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/lib/liblldbIntelFeatures.so.14
checking for references to /build/ in /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib...
patching script interpreter paths in /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib
stripping (with command strip and flags -S -p) in  /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/lib
rewriting symlink /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/share/vscode/extensions/llvm-org.lldb-vscode-0.1.0/bin/lldb-vscode to be relative to /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6
ERROR: noBrokenSymlinks: the symlink /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/lib/python3.12/site-packages/lldb/lldb-argdumper points to a missing target /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/bin/lldb-argdumper
ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
error: builder for '/nix/store/kg6bbfa13kw3pi0wzadlhh3jm9lyn3b7-lldb-14.0.6.drv' failed with exit code 1;
       last 25 log lines:
       > -- Installing: /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-instr
       > -- Installing: /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-vscode
       > -- Installing: /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-server
       > Running phase: fixupPhase
       > shrinking RPATHs of ELF executables and libraries in /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6
       > shrinking /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-argdumper
       > shrinking /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-instr
       > shrinking /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-vscode
       > shrinking /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/lldb-server
       > shrinking /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin/.lldb-wrapped
       > checking for references to /build/ in /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6...
       > patching script interpreter paths in /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6
       > stripping (with command strip and flags -S -p) in  /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/bin
       > shrinking RPATHs of ELF executables and libraries in /nix/store/658ygqrlwzfbxym9kayqmrfb21yb3ws8-lldb-14.0.6-dev
       > checking for references to /build/ in /nix/store/658ygqrlwzfbxym9kayqmrfb21yb3ws8-lldb-14.0.6-dev...
       > patching script interpreter paths in /nix/store/658ygqrlwzfbxym9kayqmrfb21yb3ws8-lldb-14.0.6-dev
       > shrinking RPATHs of ELF executables and libraries in /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib
       > shrinking /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/lib/liblldb.so.14.0.6
       > shrinking /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/lib/liblldbIntelFeatures.so.14
       > checking for references to /build/ in /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib...
       > patching script interpreter paths in /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib
       > stripping (with command strip and flags -S -p) in  /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/lib
       > rewriting symlink /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6/share/vscode/extensions/llvm-org.lldb-vscode-0.1.0/bin/lldb-vscode to be relative to /nix/store/a6j3rrig42wkhy1vxipkd7mfvfk0g6nz-lldb-14.0.6
       > ERROR: noBrokenSymlinks: the symlink /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/lib/python3.12/site-packages/lldb/lldb-argdumper points to a missing target /nix/store/cp8qzly18x4dncza6a7z6kxhvs3v9000-lldb-14.0.6-lib/bin/lldb-argdumper
       > ERROR: noBrokenSymlinks: found 1 dangling symlinks and 0 reflexive symlinks
       For full logs, run 'nix log /nix/store/kg6bbfa13kw3pi0wzadlhh3jm9lyn3b7-lldb-14.0.6.drv'.
```

### Additional context

Same error when running `nix-shell -p lldb`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.11, Athena OS, 25.05 (Warbler), 25.05beta743381.825479c345a7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"home-manager, nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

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
GitHub: https://github.com/NixOS/nixpkgs/issues/381880
