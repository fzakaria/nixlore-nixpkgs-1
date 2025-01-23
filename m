From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] enlightenment.efl: 1.27.0 -> 1.28.0
Date: Thu, 23 Jan 2025 14:38:02 +0000
Message-ID: <376141.patch.e22dd4d3165d@nixpkgs.nixlore.dev>
In-Reply-To: <376141@nixpkgs.nixlore.dev>
References: <376141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376141/commits/e22dd4d3165d5eb9f8a16208ea86fa11e183a9df
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/efl/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 94390278a683..6e7b77e2089d 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -38,7 +38,7 @@
   libtiff,
   libwebp,
   libxkbcommon,
-  luajit,
+  lua,
   lz4,
   mesa,
   mint-x-icons,
@@ -59,11 +59,11 @@
 
 stdenv.mkDerivation rec {
   pname = "efl";
-  version = "1.27.0";
+  version = "1.28.0";
 
   src = fetchurl {
     url = "http://download.enlightenment.org/rel/libs/${pname}/${pname}-${version}.tar.xz";
-    sha256 = "sha256-PfuZ+8wmjAvHl+L4PoxQPvneZihPQLOBu1l6CBhcAPQ=";
+    sha256 = "sha256-8JpD1rSGG+BswOKEnFMpZBPU5SyOMfUvyV6epfHFmjY=";
   };
 
   nativeBuildInputs = [
@@ -125,7 +125,7 @@ stdenv.mkDerivation rec {
     libspectre
     libwebp
     libxkbcommon
-    luajit
+    lua
     mint-x-icons # Mint-X is a parent icon theme of Enlightenment-X
     openjpeg
     poppler
