From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] doc: add ath*-firmware note
Date: Tue, 13 May 2025 08:03:16 +0000
Message-ID: <406698.patch.bbcff16c13a1@nixpkgs.nixlore.dev>
In-Reply-To: <406698@nixpkgs.nixlore.dev>
References: <406698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406698/commits/bbcff16c13a1410730481503dc3daf38b08efdff
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2505.section.md | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/doc/release-notes/rl-2505.section.md b/doc/release-notes/rl-2505.section.md
index afa4d0e3474e..8a401723fb2d 100644
--- a/doc/release-notes/rl-2505.section.md
+++ b/doc/release-notes/rl-2505.section.md
@@ -382,6 +382,8 @@
   - Many androidenv packages are now searchable on [search.nixos.org](https://search.nixos.org).
   - We now use the latest Google repositories, which should improve aarch64-darwin compatibility. The SDK now additionally evaluates on aarch64-linux, though not all packages are functional.
 
+- Extra firmware for Qualcomm Atheros ath10k, ath11k, and ath12k devices is now supported, as the ath10k-firmware, ath11k-firmware, and ath12k-firmware packages. Note that you may need to add this to `hardware.firmware` if you would like to use the latest from Linaro (as opposed to the versions packaged in linux-firmware).
+
 - `dwarf-fortress` audio now works again. Additionally, the `dfhack` and `dwarf-fortress-full` packages are now exposed at toplevel, making it easier to install and play Dwarf Fortress. Note that `dwarf-fortress-full` is the Nixpkgs equivalent of the Dwarf Fortress Lazy Pack.
 
 - `gerbera` now has wavpack support.
