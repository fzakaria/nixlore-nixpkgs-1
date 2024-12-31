From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.prboom: 0-unstable-2024-10-21 -> 0-unstable-2024-12-27
Date: Tue, 31 Dec 2024 18:14:49 +0000
Message-ID: <369733.patch.98052b720217@nixpkgs.nixlore.dev>
In-Reply-To: <369733@nixpkgs.nixlore.dev>
References: <369733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369733/commits/98052b7202179c21cca4e2fd237955ce8611a2fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/prboom.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/prboom.nix b/pkgs/applications/emulators/libretro/cores/prboom.nix
index 64d4e28d286f..30bc6ad2f30a 100644
--- a/pkgs/applications/emulators/libretro/cores/prboom.nix
+++ b/pkgs/applications/emulators/libretro/cores/prboom.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "prboom";
-  version = "0-unstable-2024-10-21";
+  version = "0-unstable-2024-12-27";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "libretro-prboom";
-    rev = "d25ccfb9739069824d8fff99e3ae78a58a09df01";
-    hash = "sha256-IaMreS2MSkFdZ3Jff2FOZBvKIIa4KIkp41LIg3PLl44=";
+    rev = "b3e5f8b2e8855f9c6fc7ff7a0036e4e61379177d";
+    hash = "sha256-FtPn54s/QUu8fjeUBaAQMZ6EWAixV+gawuCv2eM+qrs=";
   };
 
   makefile = "Makefile";
