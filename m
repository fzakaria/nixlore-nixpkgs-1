From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] microcode-amd-platomav: change license to unfree
Date: Wed, 21 Aug 2024 14:14:26 +0000
Message-ID: <336331.patch.1ab8c06144b2@nixpkgs.nixlore.dev>
In-Reply-To: <336331@nixpkgs.nixlore.dev>
References: <336331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336331/commits/1ab8c06144b2ac271a3ddc63edb08be6ff3f2db8
X-GitHub-Login: d-brasher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Repo states:

> Disclaimer: All the microcodes below come only from official BIOS/UEFI updates, Intel/AMD Linux Microcode Updates, Linux Distributions, Windows Updates etc which were provided and made public by various manufacturers!

This doesn't mean they are redistributable
---
 pkgs/by-name/mi/microcode-amd-platomav/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/microcode-amd-platomav/package.nix b/pkgs/by-name/mi/microcode-amd-platomav/package.nix
index 3d22ba7c62a5..600e58e45291 100644
--- a/pkgs/by-name/mi/microcode-amd-platomav/package.nix
+++ b/pkgs/by-name/mi/microcode-amd-platomav/package.nix
@@ -76,7 +76,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   meta = {
     description = "Microcode update image for AMD CPUs from platomav's github";
     homepage = "https://github.com/platomav/CPUMicrocodes";
-    license = lib.licenses.unfreeRedistributableFirmware;
+    license = lib.licenses.unfree;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       d-brasher
