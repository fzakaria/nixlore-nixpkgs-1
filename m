From: "DontEatOreo" <57304299+DontEatOreo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] shaderc: 2024.0 -> 2025.2
Date: Thu, 29 May 2025 15:03:01 +0000
Message-ID: <412105.patch.10988fe70291@nixpkgs.nixlore.dev>
In-Reply-To: <412105@nixpkgs.nixlore.dev>
References: <412105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412105/commits/10988fe70291779c9996c87233d7788b185a16e0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/google/shaderc/compare/v2024.0...v2025.2
(cherry picked from commit cd11f730eaa6d17ee4c1c4eb89f8cd3dea6c73a2)
---
 pkgs/development/compilers/shaderc/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/shaderc/default.nix b/pkgs/development/compilers/shaderc/default.nix
index cbbb42b62cfc..82c032985c86 100644
--- a/pkgs/development/compilers/shaderc/default.nix
+++ b/pkgs/development/compilers/shaderc/default.nix
@@ -16,25 +16,25 @@ let
   glslang = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "glslang";
-    rev = "6be56e45e574b375d759b89dad35f780bbd4792f";
-    hash = "sha256-tktdsj4sxwQHBavHzu1x8H28RrIqSQs/fp2TQcVCm2g=";
+    rev = "15.3.0";
+    hash = "sha256-HwFP4KJuA+BMQVvBWV0BCRj9U5I3CLEU+5bBtde2f6w=";
   };
   spirv-tools = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "360d469b9eac54d6c6e20f609f9ec35e3a5380ad";
-    hash = "sha256-Bned5Pa6zCFByfNvqD0M5t3l4uAJYkDlpe6wu8e7a3U=";
+    rev = "v2025.1";
+    hash = "sha256-2Wv0dxVQ8NvuDRTcsXkH1GKmuA6lsIuwTl0j6kbTefo=";
   };
   spirv-headers = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
-    rev = "4183b260f4cccae52a89efdfcdd43c4897989f42";
-    hash = "sha256-RKjw3H1z02bl6730xsbo38yjMaOCsHZP9xJOQbmWpnw=";
+    rev = "vulkan-sdk-1.4.309.0";
+    hash = "sha256-Q1i6i5XimULuGufP6mimwDW674anAETUiIEvDQwvg5Y=";
   };
 in
 stdenv.mkDerivation rec {
   pname = "shaderc";
-  version = "2024.0";
+  version = "2025.2";
 
   outputs = [
     "out"
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     owner = "google";
     repo = "shaderc";
     rev = "v${version}";
-    hash = "sha256-Cwp7WbaKWw/wL9m70wfYu47xoUGQW+QGeoYhbyyzstQ=";
+    hash = "sha256-u3gmH2lrkwBTZg9j4jInQceXK4MUWhKZPSPsN98mEkk=";
   };
 
   postPatch = ''
