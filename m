From: "jasonkwh" <jasonkwh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Microphone not working on NixOS 24.11
Date: Mon, 16 Dec 2024 11:48:00 +0000
Message-ID: <365577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/365577
X-GitHub-Login: jasonkwh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

My laptop is running NixOS 24.11 with kernel 6.6.63, but recently after Nix pushed the update with kernel 6.6.64 the microphone is missing and not detected (I am trying to use Google Meet/Zoom both says no device detected). I tried change to the later kernels as well e.g., 6.12.3, it's still not working. So I have to go back to the previous state with 6.6.63 kernel.

Btw, I didn't change anything in my configuration.nix, it just broke after updating.

## Steps To Reproduce

Steps to reproduce the behavior:

After I do `sudo nixos-rebuild switch` to rebuild, microphone will be missing.
Btw I am using flake.

## Expected behavior

It should work as the same as 6.6.63 kernel.

## Screenshots

## Additional context

## Metadata

My NixOS 6.6.63 info:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.63, NixOS, 24.11 (Vicuna), 24.11.20241210.a0f3e10`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/va0p2i72cm2ljwm084a0g6ji41s5qnyz-source`

My NixOS 6.6.64 info:
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.64, NixOS, 24.11 (Vicuna), 24.11.20241213.314e12b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - nixpkgs: `/nix/store/0xbni69flk8380w0apw4h640n37wn1i9-source`

## Notify maintainers

---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/365577
