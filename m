From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] appium-inspector: 2024.12.1 -> 2025.3.1
Date: Thu, 15 May 2025 08:44:50 +0000
Message-ID: <407296.patch.c60c240c00a8@nixpkgs.nixlore.dev>
In-Reply-To: <407296@nixpkgs.nixlore.dev>
References: <407296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407296/commits/c60c240c00a8a4e41488e9e23bca4fd8f8bba4b6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/appium/appium-inspector/compare/v2024.12.1...v2025.3.1
Changelog: https://github.com/appium/appium-inspector/releases/tag/v2025.3.1
(cherry picked from commit 3edc23f6a074d4e705d9aa080dd1538e4f116b72)
---
 pkgs/by-name/ap/appium-inspector/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ap/appium-inspector/package.nix b/pkgs/by-name/ap/appium-inspector/package.nix
index ac17e91e8eb6..be6e9548447b 100644
--- a/pkgs/by-name/ap/appium-inspector/package.nix
+++ b/pkgs/by-name/ap/appium-inspector/package.nix
@@ -2,7 +2,7 @@
   lib,
   buildNpmPackage,
   copyDesktopItems,
-  electron_33,
+  electron_34,
   fetchFromGitHub,
   makeDesktopItem,
   makeWrapper,
@@ -10,8 +10,8 @@
 }:
 
 let
-  electron = electron_33;
-  version = "2024.12.1";
+  electron = electron_34;
+  version = "2025.3.1";
 in
 
 buildNpmPackage {
@@ -22,10 +22,10 @@ buildNpmPackage {
     owner = "appium";
     repo = "appium-inspector";
     tag = "v${version}";
-    hash = "sha256-O2rBODsZuW6M3dM1zL2TVTPxnTPaReD+yOyBLywnxIU=";
+    hash = "sha256-Qpk3IXoegPKLKdSSzY05cT2//45TIhyVLxESd2OeWPE=";
   };
 
-  npmDepsHash = "sha256-RhRa0VgEfVv9kW+EY7yhmm6k/waYAVcvom55xUbfhDs=";
+  npmDepsHash = "sha256-vUqX8yUZCflfkDYssQelFfJLNhDeU3K4UJPPgvvEeaI=";
   npmFlags = [ "--ignore-scripts" ];
 
   nativeBuildInputs = [
