From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mgba: 0-unstable-2025-01-14 -> 0-unstable-2025-02-17
Date: Sat, 25 Jan 2025 03:56:52 +0000
Message-ID: <376574.patch.6c1977e5cb0e@nixpkgs.nixlore.dev>
In-Reply-To: <376574@nixpkgs.nixlore.dev>
References: <376574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376574/commits/6c1977e5cb0eab5aac5f1a2e0d7a4cbe60229641
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mgba.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mgba.nix b/pkgs/applications/emulators/libretro/cores/mgba.nix
index 603be01c87b0..0073417c651c 100644
--- a/pkgs/applications/emulators/libretro/cores/mgba.nix
+++ b/pkgs/applications/emulators/libretro/cores/mgba.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mgba";
-  version = "0-unstable-2025-01-14";
+  version = "0-unstable-2025-02-17";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mgba";
-    rev = "72b5a9d3c4945c381d3230d59ea484729bcfe6c7";
-    hash = "sha256-90APQtjwYh/KPrvvlnVU+3G45gaibpOEBf9MoVWOzDI=";
+    rev = "88b22735dbdbc4d6236ed872ef21ea1b4d2fc492";
+    hash = "sha256-ouwtL8vfc1LFMjfIZQ4F/ZOBW4y3VU9zovkXug0fgZY=";
   };
 
   meta = {
