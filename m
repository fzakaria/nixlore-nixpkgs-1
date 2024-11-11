From: "necrophcodr" <nc@scalehost.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ironwail: 0.7.0 -> 0.8.0
Date: Mon, 11 Nov 2024 00:06:02 +0000
Message-ID: <355098.patch.c2a9c4f0e402@nixpkgs.nixlore.dev>
In-Reply-To: <355098@nixpkgs.nixlore.dev>
References: <355098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355098/commits/c2a9c4f0e40259744367dd2cae60ff6ab19524f1
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ir/ironwail/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ir/ironwail/package.nix b/pkgs/by-name/ir/ironwail/package.nix
index 599637b3ae60..6d7ab328155a 100644
--- a/pkgs/by-name/ir/ironwail/package.nix
+++ b/pkgs/by-name/ir/ironwail/package.nix
@@ -11,6 +11,7 @@
 , libogg
 , curl
 , libxmp
+, mpg123
 , vulkan-headers
 , vulkan-loader
 , copyDesktopItems
@@ -20,11 +21,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ironwail";
-  version = "0.7.0";
+  version = "0.8.0";
 
   src = fetchurl {
     url = "https://github.com/andrei-drexler/ironwail/archive/refs/tags/v${finalAttrs.version}.tar.gz";
-    hash = "sha256-NBG0wwQWqyGWQYJmiLKfxGxpDJLw7Kwf4EnYd33dOpU=";
+    hash = "sha256-IcODVQ0FgfTi74cvJnM6cPh/Der1bbltdTTo5hITUeI=";
   };
 
   sourceRoot = "${finalAttrs.pname}-${finalAttrs.version}/Quake";
@@ -42,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     opusfile
     libogg
     libxmp
+    mpg123
     vulkan-loader
     SDL2
   ];
