From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgm2x: 0-unstable-2024-06-18 -> 0-unstable-2024-11-17
Date: Thu, 28 Nov 2024 23:46:08 +0000
Message-ID: <360009.patch.5157f42ddeec@nixpkgs.nixlore.dev>
In-Reply-To: <360009@nixpkgs.nixlore.dev>
References: <360009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360009/commits/5157f42ddeecb87a60794145e7fd10b8d9a28c61
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgm2x/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgm2x/package.nix b/pkgs/by-name/vg/vgm2x/package.nix
index 8ac19dbde93a..de1a3384f917 100644
--- a/pkgs/by-name/vg/vgm2x/package.nix
+++ b/pkgs/by-name/vg/vgm2x/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vgm2x";
-  version = "0-unstable-2024-06-18";
+  version = "0-unstable-2024-11-17";
 
   src = fetchFromGitHub {
     owner = "vampirefrog";
     repo = "vgm2x";
-    rev = "1c379d74d2365d4478abe25a12572f357d35d576";
+    rev = "615f68c160b035651d1a5111539d3d5ee0bd66a3";
     fetchSubmodules = true;
-    hash = "sha256-lWyOyaV9dDrvGfmCE7m5M8DsxcB8bzJ35Amj3DAOVeA=";
+    hash = "sha256-coPpxMF83c7WXy0BGkBMOwRA2SPQho5O8vtKcXB5Vk4=";
   };
 
   postPatch = ''
