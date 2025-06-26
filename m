From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.warp-lang: 1.7.2.post1 -> 1.7.2
Date: Thu, 26 Jun 2025 13:47:42 +0000
Message-ID: <420246.patch.15b4ee24b8b1@nixpkgs.nixlore.dev>
In-Reply-To: <420246@nixpkgs.nixlore.dev>
References: <420246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420246/commits/15b4ee24b8b1e3915aaa52b3e312e687a90ec8a2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/warp-lang/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/warp-lang/default.nix b/pkgs/development/python-modules/warp-lang/default.nix
index b544581e9055..059f57a88c27 100644
--- a/pkgs/development/python-modules/warp-lang/default.nix
+++ b/pkgs/development/python-modules/warp-lang/default.nix
@@ -29,7 +29,7 @@
 }:
 
 let
-  version = "1.7.2.post1";
+  version = "1.7.2";
 
   libmathdx = stdenv.mkDerivation (finalAttrs: {
     pname = "libmathdx";
@@ -118,7 +118,7 @@ buildPythonPackage {
     owner = "NVIDIA";
     repo = "warp";
     tag = "v${version}";
-    hash = "sha256-cT0CrD71nNZnQMimGrmnSQl6RQx4MiUv2xBFPWNI/0s=";
+    hash = "sha256-9srETxYAFbBeLeoGMNyC+QITrJaIzyyc9e44aZoWjbI=";
   };
 
   patches =
