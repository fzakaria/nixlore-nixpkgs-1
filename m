From: "Sepero" <Sepero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/29] nixfmt package
Date: Fri, 26 Apr 2024 21:48:58 +0000
Message-ID: <307074.patch.8e17d3af8d02@nixpkgs.nixlore.dev>
In-Reply-To: <307074@nixpkgs.nixlore.dev>
References: <307074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307074/commits/8e17d3af8d029f903a47e9abda55c4e6f33ea7a9
X-GitHub-Login: Sepero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/temp-throttle/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/te/temp-throttle/package.nix b/pkgs/by-name/te/temp-throttle/package.nix
index 4641b41e2d19..5355d7e08431 100644
--- a/pkgs/by-name/te/temp-throttle/package.nix
+++ b/pkgs/by-name/te/temp-throttle/package.nix
@@ -1,9 +1,7 @@
 { lib, stdenv, fetchFromGitHub }:
 
-let
-  version = "3.01";
-in
-stdenv.mkDerivation {
+let version = "3.01";
+in stdenv.mkDerivation {
   pname = "temp-throttle";
   inherit version;
   src = fetchFromGitHub {
@@ -23,7 +21,8 @@ stdenv.mkDerivation {
   '';
   meta = {
     homepage = "https://github.com/Sepero/temp-throttle";
-    description = "Linux shell script for throttling system CPU frequency based on a desired maximum temperature";
+    description =
+      "Linux shell script for throttling system CPU frequency based on a desired maximum temperature";
     mainProgram = "temp-throttle";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
