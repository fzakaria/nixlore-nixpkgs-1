From: "edeetee" <edeetee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Failing to boot on Raspberry Pi 3 from nixos-sd-image-24.11pre664135.5e0ca22929f3-aarch64-linux.img.zst
Date: Sun, 11 Aug 2024 06:48:46 +0000
Message-ID: <333865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/333865
X-GitHub-Login: edeetee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Raspberry Pi 3 is not completing boot from nixos-sd-image-24.11pre664135.5e0ca22929f3-aarch64-linux.img.zst.
It shows the rainbow boot screen.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Download and extract the aarch64 image
2. Copy to sdcard using `dd if=nixos-sd-image-24.11pre664135.5e0ca22929f3-aarch64-linux.img of=/dev/disk4`
3. Start Raspberry Pi

### Expected behavior
Pi should boot

### Additional context
My pi is booting fine with Raspbian OS.

---

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/333865
