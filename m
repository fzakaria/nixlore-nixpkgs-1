From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.citra: 0-unstable-2024-12-03 -> 0-unstable-2025-05-07
Date: Fri, 16 May 2025 03:35:50 +0000
Message-ID: <407516.patch.ccce307502ae@nixpkgs.nixlore.dev>
In-Reply-To: <407516@nixpkgs.nixlore.dev>
References: <407516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407516/commits/ccce307502aed3b73608186dd6a1446d8bca0e2b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/citra.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/citra.nix b/pkgs/applications/emulators/libretro/cores/citra.nix
index 979e9e78a58c..febf6e8413c6 100644
--- a/pkgs/applications/emulators/libretro/cores/citra.nix
+++ b/pkgs/applications/emulators/libretro/cores/citra.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "citra";
-  version = "0-unstable-2024-12-03";
+  version = "0-unstable-2025-05-07";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "citra";
-    rev = "a31aff7e1a3a66f525b9ea61633d2c5e5b0c8b31";
-    hash = "sha256-HlhY4AeFQSabrmPQWLygjPGTWkIh0U0Hv1Fv4YFu9xg=";
+    rev = "b1f9fe0c3d4d6c4e133a710bc172d9adcb40c706";
+    hash = "sha256-EI8N+tjA6UsEq7sKIZ/zxeugW/oyCF+cPKX2HTjVqNI=";
     fetchSubmodules = true;
   };
 
