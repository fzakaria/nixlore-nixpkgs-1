From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ld64: 951.9 -> 954.16
Date: Wed, 01 Jan 2025 15:51:57 +0000
Message-ID: <369988.patch.d91bce4ad55e@nixpkgs.nixlore.dev>
In-Reply-To: <369988@nixpkgs.nixlore.dev>
References: <369988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369988/commits/d91bce4ad55ee81cdb13c294cdab0599d0b96536
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/apple-oss-distributions/ld64/compare/ld64-951.9...ld64-954.16
---
 pkgs/by-name/ld/ld64/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ld/ld64/package.nix b/pkgs/by-name/ld/ld64/package.nix
index c5cd1d7b9c1e..8eefeea6d768 100644
--- a/pkgs/by-name/ld/ld64/package.nix
+++ b/pkgs/by-name/ld/ld64/package.nix
@@ -40,7 +40,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "ld64";
-  version = "951.9";
+  version = "954.16";
 
   outputs = [
     "out"
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "apple-oss-distributions";
     repo = "ld64";
     tag = "ld64-${finalAttrs.version}";
-    hash = "sha256-hLkfqgBwVPlO4gfriYOawTO5E1zSD63ZcNetm1E5I70";
+    hash = "sha256-CVIyL2J9ISZnI4+r+wp4QtOb3+3Tmz2z2Z7/qeRqHS0=";
   };
 
   patches =
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     echo 'static const char compile_stubs[] = "";' >> src/ld/compile_stubs.h
   '';
 
-  xcodeHash = "sha256-+j7Ed/6aD46SJnr3DWPfWuYWylb2FNJRPmWsUVxZJHM=";
+  xcodeHash = "sha256-qip/1eiGn8PdLThonhPq3oq2veN4E1zOiamDPBfTeNE=";
   xcodeProject = "ld64.xcodeproj";
 
   nativeBuildInputs = [
