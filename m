From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: "option does not have any effect anymore" warning does not show file name
Date: Sat, 16 Dec 2023 18:59:16 +0000
Message-ID: <274792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/274792
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm doing a nixos-rebuild to upgrade my system to 23.11 and get this warning:

> trace: warning: The boot.loader.grub.version option does not have any effect anymore, please remove it from your configuration.

This does not show the file name and path like the other:

> trace: warning: The option `boot.tmpOnTmpfsSize' defined in `/etc/nixos/configuration.nix' has been renamed to `boot.tmp.tmpfsSize'.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nixos-rebuild switch`

### Expected behavior
Warnings and Errors should be straight forward to resolve.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.6, NixOS, 23.05 (Stoat), 23.05.5184.946310306972`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.6`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-hardware, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/274792
