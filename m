From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mbrola: convert data to a fixed-output derivation
Date: Tue, 17 Oct 2023 11:22:08 +0000
Message-ID: <261619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261619
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's quite annoying that we had to redownload this 0.65G on every rebuild.  Also disk space gets saved, unless you used some deduplication (e.g. nix.settings.auto-optimise-store). And cache.nixos.org space, too.

## Things done
The resulting tree of the exposed/aggregate `mbrola` attribute looks the same to me, though symlinks happen at a bit different names.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/261619
base-commit: c61915bc9615d3995d4f4dae505ae68a359eab7b
