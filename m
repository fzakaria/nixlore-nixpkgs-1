From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.genesis-plus-gx: 0-unstable-2024-11-22 -> 0-unstable-2024-12-13
Date: Sat, 21 Dec 2024 22:52:55 +0000
Message-ID: <367233.patch.1fc409754e5e@nixpkgs.nixlore.dev>
In-Reply-To: <367233@nixpkgs.nixlore.dev>
References: <367233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367233/commits/1fc409754e5e54a6c08c36225de6526619226fa0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emulators/libretro/cores/genesis-plus-gx.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/genesis-plus-gx.nix b/pkgs/applications/emulators/libretro/cores/genesis-plus-gx.nix
index ada643de0d0a..d63a6ccbe8f5 100644
--- a/pkgs/applications/emulators/libretro/cores/genesis-plus-gx.nix
+++ b/pkgs/applications/emulators/libretro/cores/genesis-plus-gx.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "genesis-plus-gx";
-  version = "0-unstable-2024-11-22";
+  version = "0-unstable-2024-12-13";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "Genesis-Plus-GX";
-    rev = "03ebe2b96ed3f5747588de55ab3fec9add0a49c2";
-    hash = "sha256-0SAxxJqgxwQfpv4KE0J1Zr0XcGDQzCAbRku9obMamv4=";
+    rev = "3c1698778080541927f3d7011a00d2c9efe545af";
+    hash = "sha256-H310/VeGDVNz3bYEb7qIcstFc2ae0F+5+0LVVSHLeqI=";
   };
 
   meta = {
