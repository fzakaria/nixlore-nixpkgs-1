From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] assaultcube: add missing inputs for sdl2-compat, unbreak
Date: Mon, 05 May 2025 01:04:16 +0000
Message-ID: <404253.patch.11425c6e2562@nixpkgs.nixlore.dev>
In-Reply-To: <404253@nixpkgs.nixlore.dev>
References: <404253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404253/commits/11425c6e25624f21a896404da3a28373263dd4a5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/as/assaultcube/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/as/assaultcube/package.nix b/pkgs/by-name/as/assaultcube/package.nix
index ec7fc9f43e2f..7db82cf87f44 100644
--- a/pkgs/by-name/as/assaultcube/package.nix
+++ b/pkgs/by-name/as/assaultcube/package.nix
@@ -10,6 +10,8 @@
   libvorbis,
   SDL2,
   SDL2_image,
+  libGL,
+  libX11,
   makeWrapper,
   zlib,
   file,
@@ -43,6 +45,8 @@ stdenv.mkDerivation rec {
       openal
       SDL2
       SDL2_image
+      libGL
+      libX11
       libogg
       libvorbis
     ];
