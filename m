From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.freeintv: 0-unstable-2024-06-28 -> 0-unstable-2024-10-21
Date: Tue, 10 Dec 2024 20:36:20 +0000
Message-ID: <364024.patch.f0a2b7b6e271@nixpkgs.nixlore.dev>
In-Reply-To: <364024@nixpkgs.nixlore.dev>
References: <364024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364024/commits/f0a2b7b6e271d67e2e68d2b5f6e0f410d8b1b2ba
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/freeintv.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/freeintv.nix b/pkgs/applications/emulators/libretro/cores/freeintv.nix
index e5486b6a1d03..048d09cf1240 100644
--- a/pkgs/applications/emulators/libretro/cores/freeintv.nix
+++ b/pkgs/applications/emulators/libretro/cores/freeintv.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "freeintv";
-  version = "0-unstable-2024-06-28";
+  version = "0-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "freeintv";
-    rev = "6bd91d0d83d896e66b9fd7e5e239f93f00e4ad87";
-    hash = "sha256-P3devj/aAa0e/QpV68kQkLAvhrVGO8O8ijkUAobgUb0=";
+    rev = "beab9af119fc117833d2d866d8d4ea0857ec0236";
+    hash = "sha256-+3hF7OZ2OD8K3OsvzJ3+Nn3DwC7PfD+Mr3Ku2/W/fDQ=";
   };
 
   makefile = "Makefile";
