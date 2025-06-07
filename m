From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.scummvm: 0-unstable-2025-05-23 -> 0-unstable-2025-06-03
Date: Sat, 07 Jun 2025 08:25:43 +0000
Message-ID: <414679.patch.78e57a633a2c@nixpkgs.nixlore.dev>
In-Reply-To: <414679@nixpkgs.nixlore.dev>
References: <414679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414679/commits/78e57a633a2c6f5ce9b092f2269a2f53ea7a0359
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/scummvm.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/scummvm.nix b/pkgs/applications/emulators/libretro/cores/scummvm.nix
index 5bfb8e282442..1927566bd169 100644
--- a/pkgs/applications/emulators/libretro/cores/scummvm.nix
+++ b/pkgs/applications/emulators/libretro/cores/scummvm.nix
@@ -25,13 +25,13 @@ let
 in
 mkLibretroCore {
   core = "scummvm";
-  version = "0-unstable-2025-05-23";
+  version = "0-unstable-2025-06-03";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "scummvm";
-    rev = "e566a6432fd1951417bf78280cc7c741957fc419";
-    hash = "sha256-K78lyq1v3v55CCFLVAJStvfPltfkoGE9tj39gwPgZ44=";
+    rev = "55fcf4050ac1102638cd7975677f81ae1a2c2070";
+    hash = "sha256-GJqh34l7qC59l5zFnGGBeVIvyUCB9AfHKioqtCmjN2s=";
   };
 
   extraBuildInputs = [
