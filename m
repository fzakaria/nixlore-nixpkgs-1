From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vgm2x: 0-unstable-2024-12-11 -> 0-unstable-2024-12-13
Date: Mon, 23 Dec 2024 17:53:17 +0000
Message-ID: <367713.patch.62558150fc96@nixpkgs.nixlore.dev>
In-Reply-To: <367713@nixpkgs.nixlore.dev>
References: <367713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367713/commits/62558150fc964871d9d443455220ad1371479c03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vg/vgm2x/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vg/vgm2x/package.nix b/pkgs/by-name/vg/vgm2x/package.nix
index 313447062ccd..3afea59c59ac 100644
--- a/pkgs/by-name/vg/vgm2x/package.nix
+++ b/pkgs/by-name/vg/vgm2x/package.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vgm2x";
-  version = "0-unstable-2024-12-11";
+  version = "0-unstable-2024-12-13";
 
   src = fetchFromGitHub {
     owner = "vampirefrog";
     repo = "vgm2x";
-    rev = "b13c50806d2c0d67afab69e428bb43bde64d26a1";
+    rev = "ae37e3a8a2d563733c89e00597a18b5deac80b4f";
     fetchSubmodules = true;
-    hash = "sha256-5zuCemXz65giPqdjU1tIboajh8tNpkxCglreT/fbvgA=";
+    hash = "sha256-wRwfRlABy5Ojyjohs68Uqvq0otMbvBCexLpGPmx6sds=";
   };
 
   postPatch = ''
