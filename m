From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] jalv: format with nixfmt-rfc-style
Date: Tue, 22 Oct 2024 12:06:21 +0000
Message-ID: <350472.patch.1f3dcfb1a928@nixpkgs.nixlore.dev>
In-Reply-To: <350472@nixpkgs.nixlore.dev>
References: <350472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350472/commits/1f3dcfb1a928850c96f62dc18887df2db0f6ce9f
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ja/jalv/package.nix | 35 +++++++++++++++++++++++++++-----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ja/jalv/package.nix b/pkgs/by-name/ja/jalv/package.nix
index b17460e4e2e7..3c60f9c6413d 100644
--- a/pkgs/by-name/ja/jalv/package.nix
+++ b/pkgs/by-name/ja/jalv/package.nix
@@ -1,7 +1,21 @@
-{ lib, stdenv, fetchurl, gtk2, libjack2, lilv, lv2, pkg-config, python3
-, serd, sord , sratom, suil, wafHook }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gtk2,
+  libjack2,
+  lilv,
+  lv2,
+  pkg-config,
+  python3,
+  serd,
+  sord,
+  sratom,
+  suil,
+  wafHook,
+}:
 
-stdenv.mkDerivation  rec {
+stdenv.mkDerivation rec {
   pname = "jalv";
   version = "1.6.6";
 
@@ -10,9 +24,20 @@ stdenv.mkDerivation  rec {
     sha256 = "sha256-ktFBeBtmQ3MgfDQ868XpuM7UYfryb9zLld8AB7BjnhY=";
   };
 
-  nativeBuildInputs = [ pkg-config wafHook ];
+  nativeBuildInputs = [
+    pkg-config
+    wafHook
+  ];
   buildInputs = [
-    gtk2 libjack2 lilv lv2 python3 serd sord sratom suil
+    gtk2
+    libjack2
+    lilv
+    lv2
+    python3
+    serd
+    sord
+    sratom
+    suil
   ];
 
   meta = with lib; {
