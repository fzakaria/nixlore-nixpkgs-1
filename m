From: "Sandeep Patel" <96694484+sandptel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] ilia: init at 3.1
Date: Fri, 07 Feb 2025 08:02:23 +0000
Message-ID: <380024.patch.dd99ec152b4f@nixpkgs.nixlore.dev>
In-Reply-To: <380024@nixpkgs.nixlore.dev>
References: <380024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380024/commits/dd99ec152b4f6c631225ccf7607cb586709e63d8
X-GitHub-Login: sandptel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/ilia/package.nix | 28 +++++++++++++++++++++++-----
 1 file changed, 23 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/il/ilia/package.nix b/pkgs/by-name/il/ilia/package.nix
index f04f8279a5e7..03ad7e234c32 100644
--- a/pkgs/by-name/il/ilia/package.nix
+++ b/pkgs/by-name/il/ilia/package.nix
@@ -1,11 +1,29 @@
-{ pkg-config, libgee, ninja, gtk-layer-shell, lib, stdenv, makeWrapper, fetchgit
-, json-glib, gettext, fetchFromGitHub, gobject-introspection, intltool, gtk3
-, tinysparql, meson, vala, cmake, }:
+
+{
+  pkg-config,
+  libgee,
+  ninja,
+  gtk-layer-shell,
+  lib,
+  stdenv,
+  makeWrapper,
+  fetchgit,
+  json-glib,
+  gettext,
+  fetchFromGitHub,
+  gobject-introspection,
+  intltool,
+  gtk3,
+  tinysparql,
+  meson,
+  vala,
+  cmake,
+}:
 
 stdenv.mkDerivation {
   pname = "ilia";
   version = "3.1";
-
+  
   src = fetchFromGitHub {
     owner = "regolith-linux";
     repo = "ilia";
@@ -49,4 +67,4 @@ stdenv.mkDerivation {
     mainProgram = "ilia";
     platforms = lib.platforms.all;
   };
-}
+}
\ No newline at end of file
