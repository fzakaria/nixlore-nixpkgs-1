From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] pcl: 1.13.0 -> 1.15.0-rc1
Date: Fri, 14 Feb 2025 12:15:09 +0000
Message-ID: <382027.patch.02cf64767c93@nixpkgs.nixlore.dev>
In-Reply-To: <382027@nixpkgs.nixlore.dev>
References: <382027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382027/commits/02cf64767c938de70e1defa07e9773e083fc81e5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/PointCloudLibrary/pcl/compare/refs/tags/pcl-1.13.0...pcl-1.15.0-rc1

Changelog:
https://github.com/PointCloudLibrary/pcl/blob/pcl-1.15.0-rc1/CHANGES.md
---
 pkgs/by-name/pc/pcl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index 32c31cae9785..c3e954c034e5 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -16,7 +16,7 @@
   libusb1,
 
   # nativeBuildInputs
-  boost,
+  boost186,
   flann,
   libpng,
   libtiff,
@@ -31,7 +31,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pcl";
-  version = "1.13.0";
+  version = "1.15.0-rc1";
 
   src = fetchFromGitHub {
     owner = "PointCloudLibrary";
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   propagatedBuildInputs = [
-    boost
+    boost186
     flann
     libpng
     libtiff
