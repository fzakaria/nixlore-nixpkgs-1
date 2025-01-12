From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "[Backport release-24.11] nixos/alsa: rebirth from the ashes"
Date: Sun, 12 Jan 2025 19:01:16 +0000
Message-ID: <373263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373263
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#371385

Rationales for revert:

* First of all, this is a breaking change as outlined by @fpletz: https://github.com/NixOS/nixpkgs/pull/337345#issuecomment-2585793133. To quote our contribution guidelines:

  > The release branches should generally only receive backwards-compatible changes, both for the Nix expressions and derivations

  I don't see a missed deadline (no matter who's at fault) as sufficiently pressing reason to overrule this.

* Second, nobody reads the 24.11 release notes after having upgraded to 24.11, so this is pretty questionable.

Whether or not to revert on master is still to be discussed as brought up in #337345. At least the 24.11 release notes require a fix-up.

cc @fpletz @emilazy @winterqt @rnhmjoj

---
GitHub: https://github.com/NixOS/nixpkgs/pull/373263
base-commit: 400d06196af415c7ac02216d3229a8c9dba1b635
