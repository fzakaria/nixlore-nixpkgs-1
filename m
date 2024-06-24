From: "Martino Fontana" <tinozzo123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shaderc: 2024.0 -> 2024.1
Date: Mon, 24 Jun 2024 10:19:16 +0000
Message-ID: <322143.patch.c72dbebb4317@nixpkgs.nixlore.dev>
In-Reply-To: <322143@nixpkgs.nixlore.dev>
References: <322143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322143/commits/c72dbebb4317caa08f2c58224e1b8cd792af0e1f
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/shaderc/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/shaderc/default.nix b/pkgs/development/compilers/shaderc/default.nix
index 968a3014fa40..d1ccb059358f 100644
--- a/pkgs/development/compilers/shaderc/default.nix
+++ b/pkgs/development/compilers/shaderc/default.nix
@@ -8,25 +8,25 @@ let
   glslang = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "glslang";
-    rev = "6be56e45e574b375d759b89dad35f780bbd4792f";
-    hash = "sha256-tktdsj4sxwQHBavHzu1x8H28RrIqSQs/fp2TQcVCm2g=";
+    rev = "4da479aa6afa43e5a2ce4c4148c572a03123faf3";
+    hash = "sha256-LOvpgHr0+e/l1VPIZLj/s/zMte7S7HcR+7R3BxgftkM=";
   };
   spirv-tools = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Tools";
-    rev = "360d469b9eac54d6c6e20f609f9ec35e3a5380ad";
-    hash = "sha256-Bned5Pa6zCFByfNvqD0M5t3l4uAJYkDlpe6wu8e7a3U=";
+    rev = "ce46482db7ab3ea9c52fce832d27ca40b14f8e87";
+    hash = "sha256-h0qj1vhr52HaIqfwkYVMeliLjFDC8nw5NF/zcVDO0dM=";
   };
   spirv-headers = fetchFromGitHub {
     owner = "KhronosGroup";
     repo = "SPIRV-Headers";
-    rev = "4183b260f4cccae52a89efdfcdd43c4897989f42";
-    hash = "sha256-RKjw3H1z02bl6730xsbo38yjMaOCsHZP9xJOQbmWpnw=";
+    rev = "eb49bb7b1136298b77945c52b4bbbc433f7885de";
+    hash = "sha256-ApSvW0SNqOPs+FRL9VwJhhfIdFpEoF/gEbHDrlB/RoE=";
   };
 in
 stdenv.mkDerivation rec {
   pname = "shaderc";
-  version = "2024.0";
+  version = "2024.1";
 
   outputs = [ "out" "lib" "bin" "dev" "static" ];
 
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     owner = "google";
     repo = "shaderc";
     rev = "v${version}";
-    hash = "sha256-Cwp7WbaKWw/wL9m70wfYu47xoUGQW+QGeoYhbyyzstQ=";
+    hash = "sha256-2L/8n6KLVZWXt6FrYraVlZV5YqbPHD7rzXPCkD0d4kg=";
   };
 
   postPatch = ''
