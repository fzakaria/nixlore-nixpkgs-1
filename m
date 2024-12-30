From: "nyxar77" <nyxar77@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bolt Launcher .desktop File References Non-Existent Binary
Date: Mon, 30 Dec 2024 21:57:07 +0000
Message-ID: <369503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/369503
X-GitHub-Login: nyxar77
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

The `Bolt.desktop` file included with Bolt Launcher incorrectly sets the Exec field to `bolt-launcher-0.9.0`, which does not exist. The actual binary path is `/run/current-system/sw/bin/bolt-launcher` .

## Steps To Reproduce

Steps to reproduce the behavior:

1- Install Bolt Launcher on NixOS. ( unstable channel )
2- Attempt to launch it via the application menu.

## Expected behavior

The launcher should execute without modification.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.712091.3ffbbdbac056`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - channels(root): `"nixos-24.11, unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

@nezia1 

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/369503
