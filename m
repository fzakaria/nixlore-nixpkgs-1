From: "TravisWhitaker" <TravisWhitaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: uboot: 2023.07.02 -> 2024.01 bad instruction when run with qemu
Date: Sat, 04 May 2024 22:37:14 +0000
Message-ID: <309137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/309137
X-GitHub-Login: TravisWhitaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit cdc6e3f3b59d77027371a8c2c43e24b7ac0b9e80 seems to build a `ubootQemuAarch64` that uses an illegal instruction sequence when doing XHCI enumeration, see https://gitlab.com/qemu-project/qemu/-/issues/2312#note_1888152804

I'm still working out whether this is a problem with u-boot or its linker script; the problem doesn't seem to be due to anything Nixpkgs is doing as far as I can tell though.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/309137
