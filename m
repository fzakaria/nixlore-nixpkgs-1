From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/28] dhewm3: add missing libX11
Date: Wed, 02 Apr 2025 14:20:13 +0000
Message-ID: <395499.patch.38c0b94daeac@nixpkgs.nixlore.dev>
In-Reply-To: <395499@nixpkgs.nixlore.dev>
References: <395499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395499/commits/38c0b94daeac9ed77cfc8b249e3520716394046a
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dh/dhewm3/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dh/dhewm3/package.nix b/pkgs/by-name/dh/dhewm3/package.nix
index fe6d3059c172..8fccc5b7a317 100644
--- a/pkgs/by-name/dh/dhewm3/package.nix
+++ b/pkgs/by-name/dh/dhewm3/package.nix
@@ -10,6 +10,7 @@
   libjpeg,
   libogg,
   libvorbis,
+  libX11,
   openal,
   curl,
   copyDesktopItems,
@@ -44,6 +45,7 @@ stdenv.mkDerivation rec {
     SDL2
     libGLU
     libGL
+    libX11
     zlib
     libjpeg
     libogg
