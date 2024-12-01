From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Plasma freezes after entering password on NixOS 24.11
Date: Sun, 01 Dec 2024 05:58:20 +0000
Message-ID: <360678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360678
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

After upgrading to NixOS 24.11, I can't use the graphical login screen because it freezes after I enter my password. When I open a new virtual console using Ctrl+Alt+F1, I am able to successfully log in and then run `startplasma-wayland`, which launches the desktop and a KDE Wallet window asking me to enter my password (which is the same as my system password). I think this KDE Wallet behaviour is what is causing the graphical login freeze.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Launch a NixOS desktop using KDE Plasma
2. Attempt to log in
3. Observe freeze

## Expected behavior

I expect to be able to log in using the graphical login screen

## Screenshots

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.709933.c71ad5c34d51`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `"nixos-24.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360678
