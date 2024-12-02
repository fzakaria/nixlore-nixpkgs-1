From: "moni" <lythe1107@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] elf2uf2-rs: format
Date: Mon, 02 Dec 2024 20:47:54 +0000
Message-ID: <361211.patch.965af7fbcbd6@nixpkgs.nixlore.dev>
In-Reply-To: <361211@nixpkgs.nixlore.dev>
References: <361211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361211/commits/965af7fbcbd62114442c3afc4f1962dea29aad7c
X-GitHub-Login: moni-dz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elf2uf2-rs/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/elf2uf2-rs/package.nix b/pkgs/by-name/el/elf2uf2-rs/package.nix
index 99b55484c92a..191f557fbb31 100644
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
