From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pcl: 1.15.0-rc1 -> 1.15.0
Date: Sat, 22 Feb 2025 20:30:05 +0000
Message-ID: <384333.patch.11fe08ce2cbf@nixpkgs.nixlore.dev>
In-Reply-To: <384333@nixpkgs.nixlore.dev>
References: <384333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384333/commits/11fe08ce2cbf78eda4ed03fdf95f05f2b22430a1
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PointCloudLibrary/pcl/compare/refs/tags/pcl-1.15.0-rc1...pcl-1.15.0

Changelog: https://github.com/PointCloudLibrary/pcl/blob/pcl-1.15.0/CHANGES.md
---
 pkgs/by-name/pc/pcl/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pc/pcl/package.nix b/pkgs/by-name/pc/pcl/package.nix
index b96bdbb24a39..9d80edca070e 100644
--- a/pkgs/by-name/pc/pcl/package.nix
+++ b/pkgs/by-name/pc/pcl/package.nix
@@ -16,7 +16,7 @@
   libusb1,
 
   # nativeBuildInputs
-  boost186,
+  boost,
   flann,
   libpng,
   libtiff,
@@ -31,13 +31,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pcl";
-  version = "1.15.0-rc1";
+  version = "1.15.0";
 
   src = fetchFromGitHub {
     owner = "PointCloudLibrary";
     repo = "pcl";
     tag = "pcl-${finalAttrs.version}";
-    hash = "sha256-T/zvev1x4w87j6Zn9dpqwIQfmfg2MsHt2Xto8Z1vhuQ=";
+    hash = "sha256-UCuQMWGwe+YxeGj0Y6m5IT58NW2lAWN5RqyZnvyFSr4=";
   };
 
   # remove attempt to prevent (x86/x87-specific) extended precision use
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   propagatedBuildInputs = [
-    boost186
+    boost
     flann
     libpng
     libtiff
