From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame: 0-unstable-2024-11-01 -> 0-unstable-2024-12-19
Date: Tue, 31 Dec 2024 19:54:15 +0000
Message-ID: <369763.patch.7758751cd85c@nixpkgs.nixlore.dev>
In-Reply-To: <369763@nixpkgs.nixlore.dev>
References: <369763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369763/commits/7758751cd85caf487e8020ca32ba8a26ef56181f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mame.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mame.nix b/pkgs/applications/emulators/libretro/cores/mame.nix
index 85b034aa599a..0a97a0222d8e 100644
--- a/pkgs/applications/emulators/libretro/cores/mame.nix
+++ b/pkgs/applications/emulators/libretro/cores/mame.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "mame";
-  version = "0-unstable-2024-11-01";
+  version = "0-unstable-2024-12-19";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame";
-    rev = "a67797ad2f7516906ed7acef87569c6f35ca8739";
-    hash = "sha256-MF6MWQftHBYL1Uv3ZYKFqCH24nd1+M73rhUzkdftMzk=";
+    rev = "603e0a4f07d3f35deac8654208acb02e38d2627e";
+    hash = "sha256-DuXSx6itjLgxpEoYMAvu15IO3AhpIhxH0GFtftI+oWk=";
     fetchSubmodules = true;
   };
 
