From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: openjdk
Date: Mon, 12 Feb 2024 14:45:47 +0000
Message-ID: <288303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288303
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build openjdk

### Build log
```
checking if ccache is enabled... disabled, default
checking if build directory is on local disk... yes
configure: creating /build/source/build/linux-x86_64-server-release/configure-support/config.status
/build/source/build/linux-x86_64-server-release/configure-support/config.status: line 512: 0a1,347: command not found
/build/source/build/linux-x86_64-server-release/configure-support/config.status: line 513: syntax error near unexpected token `newline'
/build/source/build/linux-x86_64-server-release/configure-support/config.status: line 513: `> # This file is a shell script that caches the results of configure'
configure exiting with result code 1
error: build of '/nix/store/lxxyb7zqxnvm2hqjh6mbk7qzjniswxms-openjdk-17.0.7+7.drv' on 'ssh://nix-builder@192.168.0.22' failed: builder for '/nix/store/lxxyb7zqxnvm2hqjh6mbk7qzjniswxms-openjdk-17.0.7+7.drv' failed with exit code 1;
       last 10 log lines:
       > checking for --enable-precompiled-headers... enabled, from default 'auto'
       > checking for ccache... [not found]
       > checking if ccache is available... no, ccache binary missing or not executable
       > checking if ccache is enabled... disabled, default
       > checking if build directory is on local disk... yes
       > configure: creating /build/source/build/linux-x86_64-server-release/configure-support/config.status
       > /build/source/build/linux-x86_64-server-release/configure-support/config.status: line 512: 0a1,347: command not found
       > /build/source/build/linux-x86_64-server-release/configure-support/config.status: line 513: syntax error near unexpected token `newline'
       > /build/source/build/linux-x86_64-server-release/configure-support/config.status: line 513: `> # This file is a shell script that caches the results of configure'
       > configure exiting with result code 1
       For full logs, run 'nix log /nix/store/lxxyb7zqxnvm2hqjh6mbk7qzjniswxms-openjdk-17.0.7+7.drv'.
error: builder for '/nix/store/lxxyb7zqxnvm2hqjh6mbk7qzjniswxms-openjdk-17.0.7+7.drv' failed with exit code 1;
       last 10 log lines:
       > checking for --enable-precompiled-headers... enabled, from default 'auto'
       > checking for ccache... [not found]
       > checking if ccache is available... no, ccache binary missing or not executable
       > checking if ccache is enabled... disabled, default
       > checking if build directory is on local disk... yes
       > configure: creating /build/source/build/linux-x86_64-server-release/configure-support/config.status
       > /build/source/build/linux-x86_64-server-release/configure-support/config.status: line 512: 0a1,347: command not found
       > /build/source/build/linux-x86_64-server-release/configure-support/config.status: line 513: syntax error near unexpected token `newline'
       > /build/source/build/linux-x86_64-server-release/configure-support/config.status: line 513: `> # This file is a shell script that caches the results of configure'
       > configure exiting with result code 1
       For full logs, run 'nix log /nix/store/lxxyb7zqxnvm2hqjh6mbk7qzjniswxms-openjdk-17.0.7+7.drv'.
error: 1 dependencies of derivation '/nix/store/2yl63bs0h9xnsnaygygxzga4k8qql1fn-openjdk-minimal-jre-17.0.7+7.drv' failed to build

```
### Additional context

Add any other context about the problem here.

### Notify maintainers

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.7.3, NixOS, 23.11 (Tapir), 23.11.4144.c1a3b4e3ddda`
 - multi-user?: `yes`
 - sandbox: `relaxed`
 - version: `nix-env (Nix) 2.18.1`
 - channels(root): `"alien, android-nixpkgs, nixgl, nixos-23.11-small, nixpkgs1809-18.09-small, nixpkgs2003-20.03-small, nixpkgs2009-20.09-small, nixpkgs2105-21.05-small, nixpkgs2111-21.11-small, nixpkgs2205-22.05-small, nixpkgs2211-22.11-small, nixpkgs2305-23.05-small, nixpkgs2311-23.11-small, nixpkgsmaster, nixpkgsunstable, nur"`
 - channels(sss): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/288303
