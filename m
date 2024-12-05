From: "minegameYTB" <minegameYTB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: virt-manager 5.0.0: no sound on some vm when update to nixos 24.11
Date: Thu, 05 Dec 2024 21:07:43 +0000
Message-ID: <362201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/362201
X-GitHub-Login: minegameYTB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

when virt-manager is installed as a NixOS module and when NixOS is on version 24.11 (b681065), virt-manager keeps asking if the “super” key can be captured (at every vm startup) and the sound no longer works in the vm concerned. and the virt-manager icon is “replaced” by .virt-manager-wrapped instead of being placed in the respective icon in the gnome dock.

the problem doesn't seem to recur when I choose to boot on the NixOS 24.05 profile (bcb6888).

## Steps To Reproduce

Steps to reproduce the behavior:

1. Boot on NixOS 24.11 (b681065) with virt-manager active in the configuration (for example, here is the virt-manager configuration I use: https://github.com/minegameYTB/nixos-configuration/blob/flake/configurations/modules/specific/vm/host/).
2. start a linux vm (or windows 11 for exemple) and test change sound level

## Expected behavior

that the sound works, that the icon matches what's in the gnome dock (or dash), and that virt-manager doesn't keep asking whether special buttons should always be captured by virt-manager.

## Screenshots

the tests i performed to show the bug
[nixos-virt-manager-broken-on-24.11.zip](https://github.com/user-attachments/files/18029663/nixos-virt-manager-broken-on-24.11.zip)

## Metadata

 - nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.1, NixOS, 24.11 (Vicuna), 24.11.20241203.b681065`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/w66xaybnxjf5zhxapxs3pd3zp7gxk9dw-source`


## Notify maintainers

@fpletz
@globin 

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/362201
