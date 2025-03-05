From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.nestopia: 0-unstable-2025-01-19 -> 0-unstable-2025-02-22
Date: Wed, 05 Mar 2025 05:47:08 +0000
Message-ID: <387191.patch.9c567e10d87e@nixpkgs.nixlore.dev>
In-Reply-To: <387191@nixpkgs.nixlore.dev>
References: <387191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387191/commits/9c567e10d87efe170f5ff65c89dbebfcf3598588
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/nestopia.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/nestopia.nix b/pkgs/applications/emulators/libretro/cores/nestopia.nix
index 91b6b2a1fb56..a9ee83800e62 100644
--- a/pkgs/applications/emulators/libretro/cores/nestopia.nix
+++ b/pkgs/applications/emulators/libretro/cores/nestopia.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "nestopia";
-  version = "0-unstable-2025-01-19";
+  version = "0-unstable-2025-02-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "nestopia";
-    rev = "5b56b6b98ed5f0d7871be4c957fc9d39a608a7c0";
-    hash = "sha256-SBVvfrIaXFx984PG4pG1CE0xsTVypOfn/kCvWSgtZSA=";
+    rev = "72003d06eb9fbc2191f5a7a874abc039bde3157f";
+    hash = "sha256-fo9ZNqgMDt9s/18WDhD+7kGb9O8LF47Xk5yuIP3trqY=";
   };
 
   makefile = "Makefile";
