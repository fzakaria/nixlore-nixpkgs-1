From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.puae: 0-unstable-2025-06-14 -> 0-unstable-2025-07-10
Date: Thu, 10 Jul 2025 07:31:35 +0000
Message-ID: <423970.patch.85d760e5c835@nixpkgs.nixlore.dev>
In-Reply-To: <423970@nixpkgs.nixlore.dev>
References: <423970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423970/commits/85d760e5c835895fe000edb2f09e76e112879af0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/puae.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/puae.nix b/pkgs/applications/emulators/libretro/cores/puae.nix
index e8d1f4bec8dd..e24b389d1c35 100644
--- a/pkgs/applications/emulators/libretro/cores/puae.nix
+++ b/pkgs/applications/emulators/libretro/cores/puae.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "puae";
-  version = "0-unstable-2025-06-14";
+  version = "0-unstable-2025-07-10";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-uae";
-    rev = "3eece7a5447fde5ddf12be11bb5cb421d8fd8f97";
-    hash = "sha256-NpCbeHcziBMw5IQ/8hD9cYq9zIAMd4H0OCpK8TydieA=";
+    rev = "c59492b07f7c586064692110e8138c83ed8bc7c7";
+    hash = "sha256-ijcajte446DSjD2vJ7PNdD6Zr9Wj39kEw844g1VARJw=";
   };
 
   makefile = "Makefile";
