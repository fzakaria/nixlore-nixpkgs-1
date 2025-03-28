From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.picodrive: 0-unstable-2025-02-19 -> 0-unstable-2025-03-25
Date: Fri, 28 Mar 2025 10:42:24 +0000
Message-ID: <393964.patch.ef6990b0c9a9@nixpkgs.nixlore.dev>
In-Reply-To: <393964@nixpkgs.nixlore.dev>
References: <393964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393964/commits/ef6990b0c9a9c4cd85c0144dfd5967306d1038aa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/picodrive.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/picodrive.nix b/pkgs/applications/emulators/libretro/cores/picodrive.nix
index 52285d4e38a7..f7a8e3bc1bc9 100644
--- a/pkgs/applications/emulators/libretro/cores/picodrive.nix
+++ b/pkgs/applications/emulators/libretro/cores/picodrive.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "picodrive";
-  version = "0-unstable-2025-02-19";
+  version = "0-unstable-2025-03-25";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "picodrive";
-    rev = "6123398dfe16ada8048f5ee5255e1a9e726edbf5";
-    hash = "sha256-rgFmdZBtWpVClfcVMBa7tSGb98z5ejCln/w4GrFu4VA=";
+    rev = "752c266491ae8775dab9a98dbd94472f42b9b16f";
+    hash = "sha256-l9qYOUyQzyleWeQv74rEOEwOk6iyH43WVIUHcC6Aw2Y=";
     fetchSubmodules = true;
   };
 
