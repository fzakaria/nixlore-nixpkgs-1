From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] imageworsener: format with `nixfmt-rfc-style`
Date: Sat, 06 Jul 2024 18:49:29 +0000
Message-ID: <325095.patch.a023d4dff6a6@nixpkgs.nixlore.dev>
In-Reply-To: <325095@nixpkgs.nixlore.dev>
References: <325095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325095/commits/a023d4dff6a60cb4bae2053917c5c7d1c0f59b74
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imageworsener/package.nix | 26 ++++++++++++++++-------
 1 file changed, 18 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/im/imageworsener/package.nix b/pkgs/by-name/im/imageworsener/package.nix
index bf4c4f7a9c91..ab203ea62ea9 100644
--- a/pkgs/by-name/im/imageworsener/package.nix
+++ b/pkgs/by-name/im/imageworsener/package.nix
@@ -1,9 +1,11 @@
-{ lib, stdenv
-, fetchurl
-, zlib
-, libpng
-, libjpeg
-, libwebp
+{
+  lib,
+  stdenv,
+  fetchurl,
+  zlib,
+  libpng,
+  libjpeg,
+  libwebp,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +26,12 @@ stdenv.mkDerivation rec {
     cp readme.txt technical.txt $out/share/doc/imageworsener
   '';
 
-  buildInputs = [ zlib libpng libjpeg libwebp ];
+  buildInputs = [
+    zlib
+    libpng
+    libjpeg
+    libwebp
+  ];
 
   doCheck = true;
 
@@ -35,7 +42,10 @@ stdenv.mkDerivation rec {
     homepage = "https://entropymine.com/imageworsener/";
     changelog = "https://github.com/jsummers/${pname}/blob/${version}/changelog.txt";
     license = licenses.mit;
-    maintainers = with maintainers; [ emily smitop ];
+    maintainers = with maintainers; [
+      emily
+      smitop
+    ];
     mainProgram = "imagew";
     platforms = platforms.all;
   };
