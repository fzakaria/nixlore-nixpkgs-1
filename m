From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mame: 0-unstable-2025-03-06 -> 0-unstable-2025-04-01
Date: Tue, 08 Apr 2025 13:04:04 +0000
Message-ID: <397083.patch.e01616c9ff34@nixpkgs.nixlore.dev>
In-Reply-To: <397083@nixpkgs.nixlore.dev>
References: <397083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/397083/commits/e01616c9ff34c46cb0b2e086650de3be04c52917
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mame.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mame.nix b/pkgs/applications/emulators/libretro/cores/mame.nix
index 82855f07f20f..587f11685853 100644
--- a/pkgs/applications/emulators/libretro/cores/mame.nix
+++ b/pkgs/applications/emulators/libretro/cores/mame.nix
@@ -9,13 +9,13 @@
 }:
 mkLibretroCore {
   core = "mame";
-  version = "0-unstable-2025-03-06";
+  version = "0-unstable-2025-04-01";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mame";
-    rev = "40edadab2e445bfda9d206def9508b43b11fb96a";
-    hash = "sha256-TrDx77VCdtLuihwhlz+sYkUvegTxsG8eAn3h6KYO3z0=";
+    rev = "a638be8510d061f435e2abd46e514bb6c7e41262";
+    hash = "sha256-adMLJ3mm+02X07UwG3ojhdt1x5+FvCartxNc/EHz4CQ=";
     fetchSubmodules = true;
   };
 
