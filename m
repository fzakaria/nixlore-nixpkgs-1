From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glamoroustoolkit: binaries do not work OOTB exact program not version locked (will DL lastest)
Date: Thu, 30 May 2024 23:14:09 +0000
Message-ID: <316017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/316017
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

App does not open properly

### Steps To Reproduce
Steps to reproduce the behavior:
1. Have `pkgs.glamoroustoolkit` in $PATH (install / shell ..)
2. Run `GlamorousToolkit`

It opens a gtk file open dialog looking for a `.image` file, instead of opening the app.

As mentioned in #235084 a PharoVM (or GTVM?) image is necessary, but it should really be provided in the package?

### Expected behavior
Open the GT app!

### Notify maintainers

@akgrant43

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.18, NixOS, 23.11 (Tapir), 23.11.20240223.c5101e4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/316017
