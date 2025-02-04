From: "LucasFA" <23667494+LucasFA@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tuxedo-drivers: update license
Date: Tue, 04 Feb 2025 13:22:04 +0000
Message-ID: <379344.patch.58b3090fa677@nixpkgs.nixlore.dev>
In-Reply-To: <379344@nixpkgs.nixlore.dev>
References: <379344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379344/commits/58b3090fa6776aac5cd4b9e38968757431e21d6b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Back in november the Tuxedo drivers were relicensed
under the GPL2+ license to comply with the requirements
regarding redistribution with the Linux Kernel.

Relevant commit:
https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers/-/commit/dd8d3d6c2872a49af068a0709df8eff5628df2c4

License file:
https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers/-/blob/main/LICENSE

(cherry picked from commit 5e985da4dd26076c5621a12aeeb94dd05c7166e0)
---
 pkgs/os-specific/linux/tuxedo-drivers/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/tuxedo-drivers/default.nix b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
index eef374b27cf1..e5769c7bc36f 100644
--- a/pkgs/os-specific/linux/tuxedo-drivers/default.nix
+++ b/pkgs/os-specific/linux/tuxedo-drivers/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     broken = stdenv.hostPlatform.isAarch64 || (lib.versionOlder kernel.version "5.5");
     description = "Keyboard and hardware I/O driver for TUXEDO Computers laptops";
     homepage = "https://gitlab.com/tuxedocomputers/development/packages/tuxedo-drivers";
-    license = lib.licenses.gpl3Plus;
+    license = lib.licenses.gpl2Plus;
     longDescription = ''
       Drivers for several platform devices for TUXEDO notebooks:
       - Driver for Fn-keys
