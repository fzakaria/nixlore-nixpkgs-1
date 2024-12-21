From: "jkoking" <jkoking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos-unstable: Nerd fonts characters are blank in pkgs.nerd-fonts.jetbrains-mono
Date: Sat, 21 Dec 2024 01:39:14 +0000
Message-ID: <366979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/366979
X-GitHub-Login: jkoking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug
pkgs.nerd-fonts.jetbrains-mono is broken the characters added by nerd fonts to the jetbrains mono font do not appear.

## Steps To Reproduce

Steps to reproduce the behavior:

1. add pkgs.nerd-fonts.jetbrains-mono to your environment.
2. Change font to jetbrains mono nerd font in your terminal or text editor of choice.
3. Attempt to view a nerd fonts exclusive character

## Expected behavior
The nerd fonts characters should be a part of pkgs.nerd-fonts.jetbrains-mono

## Screenshots

What my prompt looks like when using nixos unstable
![Screenshot_20241220_193241](https://github.com/user-attachments/assets/29606cae-7fa7-415a-9390-d2d06fb0fe56)

What my prompt looks like when using nixos 24-11
![Screenshot_20241220_204245](https://github.com/user-attachments/assets/9307b127-0daf-4809-8586-3634c7192460)

## Additional context

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.12.5, NixOS, 25.05 (Warbler), 25.05.20241217.d3c42f1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.11`
 - nixpkgs: `/nix/store/6zgbbqlr7nnfxpzkyj7fsl4fpg89jbw0-source`

## Notify maintainers
@doronbehar
@rc-zb

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/366979
