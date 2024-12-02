From: "iainvm" <iainvm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Collision between proton-pass and protonmail-desktop
Date: Mon, 02 Dec 2024 17:39:35 +0000
Message-ID: <361161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/361161
X-GitHub-Login: iainvm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

Cannot install `proton-pass` and `protonmail-desktop` due to a collision
```
error: collision between `/nix/store/w730xpwlb1dpghyqksa2l4anhkvqsfc7-protonmail-desktop-1.0.6/share/app.asar' and `/nix/store/wk3x51vk1ac03khk991pvj42xrk82n1c-proton-pass-1.23.1/share/app.asar'
```
## Steps To Reproduce

Steps to reproduce the behavior:

1. Create config to install both `proton-pass` and `protonmail-desktop`
2. Switch to new config
3. Fails with Collision

## Expected behavior

Should be able to install both

## Metadata
```
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.58, NixOS, 24.11 (Vicuna), 24.11.20241025.18536bf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.9`
 - channels(root): `"nixos-23.11"`
 - nixpkgs: `/nix/store/wb6agba4kfsxpbnb5hzlq58vkjzvbsk6-source`
```
## Notify maintainers

@SebTM

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/361161
