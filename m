From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixosTests.lightdm hangs
Date: Mon, 20 Jan 2025 13:10:48 +0000
Message-ID: <375312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/375312
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The test hangs since [the last staging-next iteration](https://github.com/NixOS/nixpkgs/pull/371501), after the "TIFF conversion" error got fixed.  The nixos-unstable channel depends on this.

https://hydra.nixos.org/build/286070596
https://hydra.nixos.org/build/286067701

`.meta.maintainers`: @aszlig

---
GitHub: https://github.com/NixOS/nixpkgs/issues/375312
