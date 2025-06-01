From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/systemd-boot: switch to UKI from bzImage
Date: Sun, 01 Jun 2025 23:46:58 +0000
Message-ID: <413077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/413077
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-boot still uses bzImage.  It would be nice if we could use UKIs instead, which would be helpful for secure boot.

https://github.com/NixOS/nixpkgs/blob/f9969bf7f6a6ab7e0fadd889ddd9fa6ad8cc5288/nixos/modules/system/boot/loader/systemd-boot/systemd-boot-builder.py#L165

Related: https://github.com/NixOS/nixpkgs/issues/413039

---
GitHub: https://github.com/NixOS/nixpkgs/issues/413077
