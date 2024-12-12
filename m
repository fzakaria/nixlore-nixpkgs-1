From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgm2x: 0-unstable-2024-11-17 -> 0-unstable-2024-12-11
Date: Thu, 12 Dec 2024 18:42:22 +0000
Message-ID: <364675.patch.0520504786ee@nixpkgs.nixlore.dev>
In-Reply-To: <364675@nixpkgs.nixlore.dev>
References: <364675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364675/commits/0520504786ee9614addf7551bc393c466c127d74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgm2x/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgm2x/package.nix b/pkgs/by-name/vg/vgm2x/package.nix
index de1a3384f917..313447062ccd 100644
--- a/pkgs/by-name/vg/vgm2x/package.nix
+++ b/pkgs/by-name/vg/vgm2x/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vgm2x";
-  version = "0-unstable-2024-11-17";
+  version = "0-unstable-2024-12-11";
 
   src = fetchFromGitHub {
     owner = "vampirefrog";
     repo = "vgm2x";
-    rev = "615f68c160b035651d1a5111539d3d5ee0bd66a3";
+    rev = "b13c50806d2c0d67afab69e428bb43bde64d26a1";
     fetchSubmodules = true;
-    hash = "sha256-coPpxMF83c7WXy0BGkBMOwRA2SPQho5O8vtKcXB5Vk4=";
+    hash = "sha256-5zuCemXz65giPqdjU1tIboajh8tNpkxCglreT/fbvgA=";
   };
 
   postPatch = ''
