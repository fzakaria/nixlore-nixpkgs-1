From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lucenepp: unpin boost
Date: Thu, 29 May 2025 12:18:57 +0000
Message-ID: <412062.patch.c874cc3f75c8@nixpkgs.nixlore.dev>
In-Reply-To: <412062@nixpkgs.nixlore.dev>
References: <412062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412062/commits/c874cc3f75c851c9e925cdff50b54905efb02d9f
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build with boost 1.87 has fixed in https://github.com/NixOS/nixpkgs/pull/376024
---
 pkgs/by-name/lu/lucenepp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/lucenepp/package.nix b/pkgs/by-name/lu/lucenepp/package.nix
index c2cf950e4750..84c2dd1585e3 100644
--- a/pkgs/by-name/lu/lucenepp/package.nix
+++ b/pkgs/by-name/lu/lucenepp/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   cmake,
-  boost186,
+  boost,
   gtest,
   zlib,
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
-    boost186
+    boost
     gtest
     zlib
   ];
