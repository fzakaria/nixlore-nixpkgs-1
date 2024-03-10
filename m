From: "solomon-b" <solomon-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: haskellPackages.hercules-ci-cnix-store
Date: Sun, 10 Mar 2024 08:09:14 +0000
Message-ID: <294673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/294673
X-GitHub-Login: solomon-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. `nix-repl> :b pkgs.haskellPackages.hercules-ci-cnix-store`

### Build log
```
error: builder for '/nix/store/fbv2yjms21832jzzia2alylm2qgmnwxy-hercules-ci-cnix-store-0.3.4.0.drv' failed with exit code 1;
       last 10 log lines:
       > Dependency inline-c: using inline-c-0.9.1.10
       > Dependency inline-c-cpp: using inline-c-cpp-0.5.0.2
       > Dependency protolude: using protolude-0.3.3
       > Dependency temporary: using temporary-1.3
       > Dependency text: using text-2.0.2
       > CallStack (from HasCallStack):
       >   withMetadata, called at libraries/Cabal/Cabal/src/Distribution/Simple/Utils.hs:370:14 in Cabal-3.8.1.0:Distribution.Simple.Utils
       > Error: Setup: The pkg-config package 'nix-store' version >=2.4 && <2.17 is
       > required but the version installed on the system is version 2.18.1
       >
```
### Additional context

This occurs on 23.11.

### Notify maintainers

@roberth

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
➜ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.9, NixOS, 23.11 (Tapir), 23.11.20240308.2be119a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.1`
 - nixpkgs: `/nix/store/y0c95bwyvs80pm69hdd4b11pyq2ghiwh-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/294673
