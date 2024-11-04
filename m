From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] steghide: Format using nixfmt-rfc-style
Date: Mon, 04 Nov 2024 03:22:47 +0000
Message-ID: <353566.patch.cebf6fb82576@nixpkgs.nixlore.dev>
In-Reply-To: <353566@nixpkgs.nixlore.dev>
References: <353566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353566/commits/cebf6fb82576f051484a4a0cdd694052fe6f922d
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steghide/package.nix | 25 +++++++++++++------------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/st/steghide/package.nix b/pkgs/by-name/st/steghide/package.nix
index c62761bb2a21..71e98ac10ac0 100644
--- a/pkgs/by-name/st/steghide/package.nix
+++ b/pkgs/by-name/st/steghide/package.nix
@@ -1,11 +1,12 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, autoreconfHook
-, libjpeg
-, libmcrypt
-, libmhash
-, zlib
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  libjpeg,
+  libmcrypt,
+  libmhash,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -24,10 +25,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-     libjpeg
-     libmcrypt
-     libmhash
-     zlib
+    libjpeg
+    libmcrypt
+    libmhash
+    zlib
   ];
 
   postPatch = ''
