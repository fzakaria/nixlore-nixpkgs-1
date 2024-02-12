From: "sss123next" <sss123next@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: libreoffice-7.6.4.1
Date: Mon, 12 Feb 2024 14:56:20 +0000
Message-ID: <288307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/288307
X-GitHub-Login: sss123next
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build libreoffice-7.6.4.1

### Build log
```
checking for prefix... /nix/store/ywhj8rd1bi772n56acrdychav50lkkpd-libreoffice-7.6.4.1
checking for Google Drive client id and secret... not set
checking for Alfresco Cloud client id and secret... not set
checking for OneDrive client id and secret... not set
checking whether to enable dependency tracking... no
checking for number of processors to use... 110
checking whether g++ supports a working C++20 consteval... no
checking whether to create huge library... no
checking whether to use icerun wrapper... no
checking MPL subset... no restrictions
checking formula logger... no
checking for coredumpctl support... checking for coredumpctl... no
checking for jq... no
checking for systemd-escape... no
checking for systemd-run... no
no
configure: setting up the build environment variables...
configure: creating ./config.status
./config.status: line 531: 0a1,579: command not found
./config.status: line 532: syntax error near unexpected token `newline'
./config.status: line 532: `> # This file is a shell script that caches the results of configure'
error: build of '/nix/store/sajb4padk9l68dphna18339jdjcblss4-libreoffice-7.6.4.1.drv' on 'ssh://nix-builder@192.168.0.22' failed: builder for '/nix/store/sajb4padk9l68dphna18339jdjcblss4-libreoffice-7.6.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > checking for coredumpctl support... checking for coredumpctl... no
       > checking for jq... no
       > checking for systemd-escape... no
       > checking for systemd-run... no
       > no
       > configure: setting up the build environment variables...
       > configure: creating ./config.status
       > ./config.status: line 531: 0a1,579: command not found
       > ./config.status: line 532: syntax error near unexpected token `newline'
       > ./config.status: line 532: `> # This file is a shell script that caches the results of configure'
       For full logs, run 'nix log /nix/store/sajb4padk9l68dphna18339jdjcblss4-libreoffice-7.6.4.1.drv'.
error: builder for '/nix/store/sajb4padk9l68dphna18339jdjcblss4-libreoffice-7.6.4.1.drv' failed with exit code 1;
       last 10 log lines:
       > checking for coredumpctl support... checking for coredumpctl... no
       > checking for jq... no
       > checking for systemd-escape... no
       > checking for systemd-run... no
       > no
       > configure: setting up the build environment variables...
       > configure: creating ./config.status
       > ./config.status: line 531: 0a1,579: command not found
       > ./config.status: line 532: syntax error near unexpected token `newline'
       > ./config.status: line 532: `> # This file is a shell script that caches the results of configure'
       For full logs, run 'nix log /nix/store/sajb4padk9l68dphna18339jdjcblss4-libreoffice-7.6.4.1.drv'.
error: 1 dependencies of derivation '/nix/store/dcy08gjipirpllfzwbj8330jlpxsgpgn-libreoffice-7.6.4.1-wrapped.drv' failed to build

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
1 - sandbox: `relaxed`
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
GitHub: https://github.com/NixOS/nixpkgs/issues/288307
