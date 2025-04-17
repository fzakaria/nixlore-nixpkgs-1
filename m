From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.picodrive: 0-unstable-2025-04-03 -> 0-unstable-2025-04-10
Date: Thu, 17 Apr 2025 19:36:12 +0000
Message-ID: <399551.patch.b9a0f268fadb@nixpkgs.nixlore.dev>
In-Reply-To: <399551@nixpkgs.nixlore.dev>
References: <399551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399551/commits/b9a0f268fadbfe53ec47d00648993a0e41182f56
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/picodrive.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/picodrive.nix b/pkgs/applications/emulators/libretro/cores/picodrive.nix
index 04843e9eee1d..59ab241ed787 100644
--- a/pkgs/applications/emulators/libretro/cores/picodrive.nix
+++ b/pkgs/applications/emulators/libretro/cores/picodrive.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "picodrive";
-  version = "0-unstable-2025-04-03";
+  version = "0-unstable-2025-04-10";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "picodrive";
-    rev = "1a08d73159820bb31941d8c5ed6242a74bd4b332";
-    hash = "sha256-849XeceXoPHpOMlxVtHgL2TYQTHibUbGs0oHBEiCzvw=";
+    rev = "c4332d608c1005a46ce51236ade9894e0d32e52b";
+    hash = "sha256-qu5pnqHHO/k8OO2XXwd/H7AQsutmnMz+RBT6ZZFXZgk=";
     fetchSubmodules = true;
   };
 
