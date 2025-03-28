From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.nestopia: 0-unstable-2025-03-16 -> 0-unstable-2025-03-22
Date: Fri, 28 Mar 2025 10:42:23 +0000
Message-ID: <393963.patch.5858e26eefd2@nixpkgs.nixlore.dev>
In-Reply-To: <393963@nixpkgs.nixlore.dev>
References: <393963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393963/commits/5858e26eefd208778f1b30d19fa32c0f8983cdb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/nestopia.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/nestopia.nix b/pkgs/applications/emulators/libretro/cores/nestopia.nix
index 43a3483f2850..9ec7d0031f50 100644
--- a/pkgs/applications/emulators/libretro/cores/nestopia.nix
+++ b/pkgs/applications/emulators/libretro/cores/nestopia.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "nestopia";
-  version = "0-unstable-2025-03-16";
+  version = "0-unstable-2025-03-22";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "nestopia";
-    rev = "83d4f6227d14c817c8c75d2b6ad69514acb8fc4b";
-    hash = "sha256-3BTQbtascDymbJK1ECjaoE9z1fVMnmvcdO+c4aCWuFE=";
+    rev = "b3eb368603cd519d54bb4886d2934ee4fd188081";
+    hash = "sha256-gaMZEP+8vCb/b9lhrXcUK4N7v9uxX/FVgnzK48rxyHQ=";
   };
 
   makefile = "Makefile";
