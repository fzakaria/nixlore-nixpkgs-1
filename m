From: "moni-dz" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] elf2uf2-rs: format with nixfmt-rfc-style
Date: Sat, 28 Dec 2024 12:44:38 +0000
Message-ID: <368805.patch.51f29e767105@nixpkgs.nixlore.dev>
In-Reply-To: <368805@nixpkgs.nixlore.dev>
References: <368805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368805/commits/51f29e76710539ee6184a974d017032e901f98ba
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elf2uf2-rs/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elf2uf2-rs/package.nix b/pkgs/by-name/el/elf2uf2-rs/package.nix
index 1191c68c9fd7..5d455519c208 100644
--- a/pkgs/by-name/el/elf2uf2-rs/package.nix
+++ b/pkgs/by-name/el/elf2uf2-rs/package.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, rustPlatform, fetchCrate, pkg-config, udev }:
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchCrate,
+  pkg-config,
+  udev,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "elf2uf2-rs";
@@ -23,6 +30,9 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/JoNil/elf2uf2-rs";
     license = with licenses; [ bsd0 ];
     platforms = platforms.linux ++ platforms.darwin;
-    maintainers = with maintainers; [ polygon moni ];
+    maintainers = with maintainers; [
+      polygon
+      moni
+    ];
   };
 }
