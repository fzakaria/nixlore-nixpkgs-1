From: "dacioromero" <dacioromero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: rhythmbox: does not display generic player
Date: Tue, 19 Nov 2024 08:12:28 +0000
Message-ID: <357188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/357188
X-GitHub-Login: dacioromero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

I have an iPod classic flashed with Rockbox that I'm wanting to use with Rythmbox. On NixOS when I mount my iPod with Dolphin Rythmbox doesn't display under a "Devices" tab. As a sanity check I tested this on Arch Linux and it works without problem, so I suspect something is wrong in Nix-land.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Plug in and mount an iPod classic
2. Observe Rythmbox

## Expected behavior

The iPod's partition should appear in Rythmbox.

## Screenshots

How it appears on Arch Linux:

![image](https://github.com/user-attachments/assets/b0704874-2698-4b1c-aa15-ac3d7c52bee5)

## Additional context

N/A

## Metadata

```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.7, NixOS, 24.11 (Vicuna), 24.11.20241111.dc460ec`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(dacio): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/nix/store/4r8s42c9mwfvgdlxv0izb1cmlzrsb5nz-source`
```

## Notify maintainers

@rasendubi

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/357188
