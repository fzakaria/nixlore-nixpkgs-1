From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos: /run/opengl-driver/lib/gbm/dri_gbm.so not available
Date: Thu, 26 Dec 2024 16:58:16 +0000
Message-ID: <368379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/368379
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
Programs, such as Electron, expect that `/run/opengl-driver/lib/gbm/dri_gbm.so` is available. But on latest stable it doesn't happen.

## Steps To Reproduce

Steps to reproduce the behavior:

1. ls /run/opengl-driver/lib/gbm/dri_gbm.so
2. realise it doesn't exist (also some programs complain about it)

## Expected behavior
That specific file exists

## Screenshots

## Additional context

## Metadata
```
fetching git input 'git+file:///home/lucasew/.dotfiles'
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.67, NixOS, 24.11 (Vicuna), 24.11pre-git`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Lix, like Nix) 2.91.1
System type: x86_64-linux
Additional system types: i686-linux, x86_64-v1-linux, x86_64-v2-linux, x86_64-v3-linux
Features: gc, signed-caches
System configuration file: /etc/nix/nix.conf
User configuration files: /home/lucasew/.config/nix/nix.conf:/etc/xdg/nix/nix.conf:/guix/current/etc/xdg/nix/nix.conf:/home/lucasew/.guix-home/profile/etc/xdg/nix/nix.conf:/home/lucasew/.guix-profile/etc/xdg/nix/nix.conf:/home/lucasew/.local/share/flatpak/exports/etc/xdg/nix/nix.conf:/var/lib/flatpak/exports/etc/xdg/nix/nix.conf:/home/lucasew/.nix-profile/etc/xdg/nix/nix.conf:/nix/profile/etc/xdg/nix/nix.conf:/home/lucasew/.local/state/nix/profile/etc/xdg/nix/nix.conf:/etc/profiles/per-user/lucasew/etc/xdg/nix/nix.conf:/nix/var/nix/profiles/default/etc/xdg/nix/nix.conf:/run/current-system/sw/etc/xdg/nix/nix.conf
Store directory: /nix/store
State directory: /nix/var/nix
Data directory: /nix/store/bimspgs3cpapsbz7a2vi690916fgrvs5-lix-2.91.1/share`
 - nixpkgs: `/nix/store/4hpdrd3qvj7nks3rrimqm2jdmcga8isc-source`
```
## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/368379
