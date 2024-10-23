From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] gtklock-userinfo-module: format with nixfmt-rfc-style
Date: Wed, 23 Oct 2024 08:27:43 +0000
Message-ID: <350671.patch.676b56208b33@nixpkgs.nixlore.dev>
In-Reply-To: <350671@nixpkgs.nixlore.dev>
References: <350671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350671/commits/676b56208b33ea570396834282c87c1c3b72f33e
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gt/gtklock-userinfo-module/package.nix    | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gt/gtklock-userinfo-module/package.nix b/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
index 72e650861cd3..fdecaa9d0d8f 100644
--- a/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
+++ b/pkgs/by-name/gt/gtklock-userinfo-module/package.nix
@@ -1,10 +1,11 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, gtk3
-, glib
-, accountsservice
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  gtk3,
+  glib,
+  accountsservice,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,7 +21,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ gtk3 glib accountsservice ];
+  buildInputs = [
+    gtk3
+    glib
+    accountsservice
+  ];
 
   makeFlags = [ "PREFIX=$(out)" ];
 
