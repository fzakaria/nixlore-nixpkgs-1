From: "Andrey Shaat" <104313094+ASHGOLDOFFICIAL@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] firefox-gnome-theme: init at 131
Date: Fri, 24 May 2024 08:48:49 +0000
Message-ID: <314231.patch.4b1466a46dcb@nixpkgs.nixlore.dev>
In-Reply-To: <314231@nixpkgs.nixlore.dev>
References: <314231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314231/commits/4b1466a46dcb5441303ee7b2611aef57d5349651
X-GitHub-Login: ASHGOLDOFFICIAL
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firefox-gnome-theme/package.nix | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/firefox-gnome-theme/package.nix b/pkgs/by-name/fi/firefox-gnome-theme/package.nix
index f339fd97aead..76708c7a21f7 100644
--- a/pkgs/by-name/fi/firefox-gnome-theme/package.nix
+++ b/pkgs/by-name/fi/firefox-gnome-theme/package.nix
@@ -1,4 +1,8 @@
-{ lib, stdenv, fetchFromGitHub }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
 
 stdenv.mkDerivation (finalAttr: {
   pname = "firefox-gnome-theme";
@@ -11,7 +15,10 @@ stdenv.mkDerivation (finalAttr: {
     hash = "sha256-nf+0/UR5TZArp3Dn3NS3nB+ZGqecTOTOZRCFM3a1veM=";
   };
 
-  outputs = [ "out" "doc" ];
+  outputs = [
+    "out"
+    "doc"
+  ];
 
   strictDeps = true;
 
@@ -33,8 +40,7 @@ stdenv.mkDerivation (finalAttr: {
       This theme follows latest GNOME Adwaita style.
     '';
     homepage = "https://github.com/rafaelmardojai/firefox-gnome-theme";
-    downloadPage =
-      "https://github.com/rafaelmardojai/firefox-gnome-theme/releases";
+    downloadPage = "https://github.com/rafaelmardojai/firefox-gnome-theme/releases";
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [ ashgoldofficial ];
     platforms = lib.platforms.all;
