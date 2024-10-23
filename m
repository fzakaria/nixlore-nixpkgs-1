From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/13] gtklock-playerctl-module: format with nixfmt-rfc-style
Date: Wed, 23 Oct 2024 08:27:39 +0000
Message-ID: <350671.patch.77df6568e1c0@nixpkgs.nixlore.dev>
In-Reply-To: <350671@nixpkgs.nixlore.dev>
References: <350671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350671/commits/77df6568e1c0bbd475c551a4ce0e84ebb4bd6735
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gt/gtklock-playerctl-module/package.nix   | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/gt/gtklock-playerctl-module/package.nix b/pkgs/by-name/gt/gtklock-playerctl-module/package.nix
index ac3c31ca0a03..356c04fb82c1 100644
--- a/pkgs/by-name/gt/gtklock-playerctl-module/package.nix
+++ b/pkgs/by-name/gt/gtklock-playerctl-module/package.nix
@@ -1,10 +1,11 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, pkg-config
-, gtk3
-, playerctl
-, libsoup
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  gtk3,
+  playerctl,
+  libsoup,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,7 +21,11 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ pkg-config ];
 
-  buildInputs = [ gtk3 playerctl libsoup ];
+  buildInputs = [
+    gtk3
+    playerctl
+    libsoup
+  ];
 
   makeFlags = [ "PREFIX=$(out)" ];
 
