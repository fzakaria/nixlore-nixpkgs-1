From: "Patrick Hofmann" <git@hfmnn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] Syntax update
Date: Wed, 12 Feb 2025 08:10:35 +0000
Message-ID: <381390.patch.b4fbc50e4527@nixpkgs.nixlore.dev>
In-Reply-To: <381390@nixpkgs.nixlore.dev>
References: <381390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381390/commits/b4fbc50e452760a9605044b30ca6c67b84ba64ce
X-GitHub-Login: pahofmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zo/zoho-mail/package.nix | 40 +++++++++++++++------------
 1 file changed, 22 insertions(+), 18 deletions(-)

diff --git a/pkgs/by-name/zo/zoho-mail/package.nix b/pkgs/by-name/zo/zoho-mail/package.nix
index 660398bf84a3..822031dd3f32 100644
--- a/pkgs/by-name/zo/zoho-mail/package.nix
+++ b/pkgs/by-name/zo/zoho-mail/package.nix
@@ -1,20 +1,21 @@
-{ lib
-, stdenv
-, fetchurl
-, autoPatchelfHook
-, dpkg
-, ffmpeg-full
-, glib
-, gtk3
-, wrapGAppsHook
-, nss
-, xdg-utils
-, nspr
-, mesa
-, systemd
-, libglvnd
-, libGL
-, libGLU
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoPatchelfHook,
+  dpkg,
+  ffmpeg-full,
+  glib,
+  gtk3,
+  wrapGAppsHook3,
+  nss,
+  xdg-utils,
+  nspr,
+  mesa,
+  systemd,
+  libglvnd,
+  libGL,
+  libGLU,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,7 +27,10 @@ stdenv.mkDerivation rec {
     hash = "sha256-03jahxpn4lf7i8923v2wr3zahp7cw1s0l9ikivxbfxgighyabpa6";
   };
 
-  nativeBuildInputs = [ autoPatchelfHook wrapGAppsHook ];
+  nativeBuildInputs = [
+    autoPatchelfHook
+    wrapGAppsHook
+  ];
 
   dontWrapGApps = true;
 
