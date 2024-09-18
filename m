From: "nydragon" <nydragon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sigrok-cli: x2lafw: Failed to open potential device LIBUSB_ERROR_ACCESS
Date: Wed, 18 Sep 2024 15:25:59 +0000
Message-ID: <342825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/342825
X-GitHub-Login: nydragon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Sigrok errors while detecting connected logic analyzer.
```
sr: fx2lafw: Failed to open potential device with VID:PID 0925:3881: LIBUSB_ERROR_ACCESS.
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. connect logic analyzer over USB
2. run sigrok-cli --scan

### Expected behavior
Sigrok to detect the logic analyzer properly

### Additional context
I am using a saldae logic analyzer. I have the `pulseview` and `sigrok-firmware-fx2lafw` packages installed and added my user to the `plugdev` rule. This works on Arch.

The udev rules do not seem to fire, however I am unsure if I correctly checked for that.

### Notify maintainers

@bjornfor
@vifino

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.50, NixOS, 24.11 (Vicuna), 24.11.20240911.4f807e8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.18.5`
 - channels(root): `"home-manager-23.11.tar.gz, nixos-23.11, nixos-unstable"`
 - nixpkgs: `/nix/store/2pw5bsq1r80lcvvh2wp89m142nln1zpl-source`
```
---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/342825
