From: "imoBooze" <imoBooze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bluetooth resumes on suspend even when hardware.bluetooth.powerOnBoot is set to false
Date: Sun, 01 Dec 2024 19:05:55 +0000
Message-ID: <360839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/360839
X-GitHub-Login: imoBooze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Describe the bug

When Bluetooth is inactive, it gets resumed every time the device wakes from suspend. I am unsure if this is to be expected.

## Steps To Reproduce

Steps to reproduce the behavior:

1. Enable Bluetooth
2. Set `hardware.bluetooth.powerOnBoot = true;`
3. Suspend the device
4. Wake the device

## Expected behavior

Bluetooth should remain disabled.

## Metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.11.5-zen1, NixOS, 25.05 (Warbler), 25.05.20241125.4633a7c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.24.10`
 - channels(root): `""`
 - nixpkgs: `/nix/store/frfyxcpzsdasdin76x83krbhpgkis8b0-source`
## Notify maintainers

@AndersonTorres
---

Note for maintainers: Please tag this issue in your PR.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/360839
