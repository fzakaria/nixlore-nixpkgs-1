From: "kumarc-rishikesh" <kumarc-rishikesh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: Apache Spark, Scala
Date: Tue, 17 Sep 2024 23:44:47 +0000
Message-ID: <342678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342678
X-GitHub-Login: kumarc-rishikesh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. Using nixos-24.05, home-manager/release-24.05
2. Add pkgs.scala to home.packages
3. Add pkgs.spark_3_14 to home.packages

### Build log
```
warning: Git tree '/home/rkc/.dotfiles' is dirty
error: builder for '/nix/store/dfs0js33s9i66q62snhlfj60xklw4ira-home-manager-path.drv' failed with exit code 25;
       last 1 log lines:
       > error: collision between `/nix/store/jiwizhia3czciywlzhh1rfjz6m4w0cl6-spark-3.4.2/LICENSE' and `/nix/store/7b0pma5iv67cxxryi1lsfxrn4fsqpbyd-scala-2.13.12/LICENSE'
       For full logs, run 'nix log /nix/store/dfs0js33s9i66q62snhlfj60xklw4ira-home-manager-path.drv'.
error: 1 dependencies of derivation '/nix/store/gw0fa3xas2dln4q4ns49l3rfnslbgfxh-home-manager-generation.drv' failed to build
```
### Additional context
I am using NixOS and home manager as Nix Flakes. The issue seems similar to [this issue](https://discourse.nixos.org/t/collision-between-2-license-txt-from-2-different-packages/22071/3) on the discourse.

### Notify maintainers

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.45, NixOS, 24.05 (Uakari), 24.05.20240813.4a92571`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"nixos-23.11"`
 - channels(rkc): `"nixos"`
 - nixpkgs: `/nix/store/7840m01bg4qkhh3kq6mlrsi3s352qkc1-source`
```
---

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342678
