From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wsmancli: 2.6.2 -> 2.8.0
Date: Wed, 12 Mar 2025 21:17:04 +0000
Message-ID: <389361.patch.a0b18b13527c@nixpkgs.nixlore.dev>
In-Reply-To: <389361@nixpkgs.nixlore.dev>
References: <389361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389361/commits/a0b18b13527c0bfb22db4582875cd588acf132c1
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ws/wsmancli/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ws/wsmancli/package.nix b/pkgs/by-name/ws/wsmancli/package.nix
index 4f2ac4aaf3a9..70e9e9b4f9f1 100644
--- a/pkgs/by-name/ws/wsmancli/package.nix
+++ b/pkgs/by-name/ws/wsmancli/package.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
@@ -10,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "wsmancli";
-  version = "2.6.2";
+  version = "2.8.0";
 
   src = fetchFromGitHub {
     owner = "Openwsman";
     repo = "wsmancli";
-    rev = "v${version}";
-    sha256 = "sha256-A2PVhQuKVTZ/nDKyy+vZVBNLB/3xujBYBzUEWcTIYYg=";
+    tag = "v${version}";
+    hash = "sha256-pTA5p5+Fuiw2lQaaSKnp/29HMy8NZNTFwP5K/+sJ9OU=";
   };
 
   nativeBuildInputs = [
@@ -33,7 +32,7 @@ stdenv.mkDerivation rec {
     touch AUTHORS NEWS README
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Openwsman command-line client";
     longDescription = ''
       Openwsman provides a command-line tool, wsman, to perform basic
