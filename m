From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mp3fs: add missing zlib
Date: Thu, 06 Mar 2025 18:09:42 +0000
Message-ID: <387670.patch.b327d513a624@nixpkgs.nixlore.dev>
In-Reply-To: <387670@nixpkgs.nixlore.dev>
References: <387670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387670/commits/b327d513a624ab6e45e2b39b46b22a5ee1ada0a2
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mp3fs/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/mp/mp3fs/package.nix b/pkgs/by-name/mp/mp3fs/package.nix
index 05785669fada..0e9ee3fd0bac 100644
--- a/pkgs/by-name/mp/mp3fs/package.nix
+++ b/pkgs/by-name/mp/mp3fs/package.nix
@@ -10,6 +10,7 @@
   autoreconfHook,
   pkg-config,
   pandoc,
+  zlib,
 }:
 
 stdenv.mkDerivation rec {
@@ -41,6 +42,7 @@ stdenv.mkDerivation rec {
     lame
     libid3tag
     libvorbis
+    zlib
   ];
 
   enableParallelBuilding = true;
