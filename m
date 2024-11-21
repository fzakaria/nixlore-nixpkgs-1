From: "nikolaizombie1" <fabio.matos999@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Format packages.nix.
Date: Thu, 21 Nov 2024 00:39:08 +0000
Message-ID: <357727.patch.1734587fdf9c@nixpkgs.nixlore.dev>
In-Reply-To: <357727@nixpkgs.nixlore.dev>
References: <357727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357727/commits/1734587fdf9c26517807fbd70258b0b5d757129f
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../co/color-scheme-generator/package.nix       | 17 ++++++-----------
 1 file changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/co/color-scheme-generator/package.nix b/pkgs/by-name/co/color-scheme-generator/package.nix
index a2af281b70eb..74a66b49d0db 100644
--- a/pkgs/by-name/co/color-scheme-generator/package.nix
+++ b/pkgs/by-name/co/color-scheme-generator/package.nix
@@ -1,9 +1,4 @@
-{
-  rustPlatform,
-  fetchFromGitHub,
-  lib,
-  perl
-}:
+{ rustPlatform, fetchFromGitHub, lib, perl }:
 
 rustPlatform.buildRustPackage rec {
   pname = "color-scheme-generator";
@@ -23,20 +18,20 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Quickly generate color schemes for waybar from an image.";
     longDescription = ''
-    color_scheme_generator is a command line utility used to analyze images and generate color themes from them given a path to an image.
+      color_scheme_generator is a command line utility used to analyze images and generate color themes from them given a path to an image.
 
-    This command line utility behaves like a standard UNIX utility where the path to the image can be either piped in or sent a command line argument.
+      This command line utility behaves like a standard UNIX utility where the path to the image can be either piped in or sent a command line argument.
 
-    The intended purpose of this application is to automatically create color themes for Waybar, but it can be used for the bar in AwesomeWM or other applications to theme based on the on an image. This utility has a cache for the image analysis. This means that once an image has been analyzed once, the result will be saved in the cache and when an image is analyzed again, the results will be returned instantly
+      The intended purpose of this application is to automatically create color themes for Waybar, but it can be used for the bar in AwesomeWM or other applications to theme based on the on an image. This utility has a cache for the image analysis. This means that once an image has been analyzed once, the result will be saved in the cache and when an image is analyzed again, the results will be returned instantly
 
     '';
     homespage = "https://github.com/nikolaizombie1/color_scheme_generator";
     license = licenses.gpl3;
-    maintainers = [ {
+    maintainers = [{
       name = "Fabio J. Matos Nieves";
       email = "fabio.matos999@gmail.com";
       githubId = "70602908";
       github = "nikolaizombie1";
-    } ];
+    }];
   };
 }
