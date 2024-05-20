From: "kirasok" <kirasok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: android-studio
Date: Mon, 20 May 2024 12:12:26 +0000
Message-ID: <313111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/313111
X-GitHub-Login: kirasok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:
1. build *android-studio*
```bash
NIXPKGS_ALLOW_UNFREE=1 nix profile install nixpkgs#android-studio --impure
```
### Build log
```
error:
       … while setting up the build environment

       error: getting status of '/run/systemd/resolve': No such file or directory
```
### Additional context

I don't use `systemd-resolved`. Is it possible to install android-studio with nix without `systemd-resolved`?.

### Notify maintainers

@alapshin

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.9.1-zen1-1-zen, Arch Linux, noversion, rolling`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.22.1`
 - nixpkgs: `/home/k/.nix-defexpr/channels/nixpkgs`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/313111
