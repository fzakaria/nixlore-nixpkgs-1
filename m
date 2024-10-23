From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] gtklock: format with nixfmt-rfc-style
Date: Wed, 23 Oct 2024 08:27:37 +0000
Message-ID: <350671.patch.e220f5b28da0@nixpkgs.nixlore.dev>
In-Reply-To: <350671@nixpkgs.nixlore.dev>
References: <350671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350671/commits/e220f5b28da0e8b5292fc7c3fbe0766ca08b4b76
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtklock/package.nix | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gt/gtklock/package.nix b/pkgs/by-name/gt/gtklock/package.nix
index 79e3870b81a4..0f60a056dbda 100644
--- a/pkgs/by-name/gt/gtklock/package.nix
+++ b/pkgs/by-name/gt/gtklock/package.nix
@@ -1,14 +1,15 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, meson
-, ninja
-, scdoc
-, pkg-config
-, wrapGAppsHook3
-, gtk3
-, pam
-, gtk-session-lock
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  scdoc,
+  pkg-config,
+  wrapGAppsHook3,
+  gtk3,
+  pam,
+  gtk-session-lock,
 }:
 
 stdenv.mkDerivation rec {
@@ -50,7 +51,10 @@ stdenv.mkDerivation rec {
     ''; # Following  nixpkgs/pkgs/applications/window-managers/sway/lock.nix
     homepage = "https://github.com/jovanlanik/gtklock";
     license = licenses.gpl3Only;
-    maintainers = with maintainers; [ dit7ya aleksana ];
+    maintainers = with maintainers; [
+      dit7ya
+      aleksana
+    ];
     platforms = platforms.linux;
     mainProgram = "gtklock";
   };
