From: "Filippos Tsimas" <filippos.tsimas@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emulationstation-de: 3.1.0 -> 3.1.1
Date: Sun, 15 Dec 2024 18:02:40 +0000
Message-ID: <365405.patch.b82824f5bdb1@nixpkgs.nixlore.dev>
In-Reply-To: <365405@nixpkgs.nixlore.dev>
References: <365405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365405/commits/b82824f5bdb1c7d6baf043004a4d8fd8738b10a2
X-GitHub-Login: ftsimas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/es-de/emulationstation-de/-/blob/master/CHANGELOG.md#version-311--311-39
---
 pkgs/by-name/em/emulationstation-de/package.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/em/emulationstation-de/package.nix b/pkgs/by-name/em/emulationstation-de/package.nix
index 4df66e9e257e..303ac29acb82 100644
--- a/pkgs/by-name/em/emulationstation-de/package.nix
+++ b/pkgs/by-name/em/emulationstation-de/package.nix
@@ -20,19 +20,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "emulationstation-de";
-  version = "3.1.0";
+  version = "3.1.1";
 
   src = fetchzip {
     url = "https://gitlab.com/es-de/emulationstation-de/-/archive/v${finalAttrs.version}/emulationstation-de-v${finalAttrs.version}.tar.gz";
-    hash = "sha256-v9nOY9T5VOVLBUKoDXqwYa1iYvW42iGA+3kpPUOmHkg=";
+    hash = "sha256-pQHT/BEtIWc8tQXPjU5KFt8jED+4IqcZR+VMmAFc940=";
   };
 
   patches = [
-    (fetchpatch {
-      name = "fix-buffer-overflow-detection-with-gcc-fortification";
-      url = "https://gitlab.com/es-de/emulationstation-de/-/commit/41fd33fdc3dacef507b987ed316aec2b0d684317.patch";
-      sha256 = "sha256-LHJ11mtBn8hRU97+Lz9ugPTTGUAxrPz7yvyxqNOAYKY=";
-    })
     ./001-add-nixpkgs-retroarch-cores.patch
   ];
 
