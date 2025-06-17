From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.snes9x: 0-unstable-2025-05-03 -> 0-unstable-2025-06-13
Date: Tue, 17 Jun 2025 21:38:37 +0000
Message-ID: <417657.patch.a482b3f2af2c@nixpkgs.nixlore.dev>
In-Reply-To: <417657@nixpkgs.nixlore.dev>
References: <417657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417657/commits/a482b3f2af2cf3ad0696ef5a231f4be6d2c0c2e9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/snes9x.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/snes9x.nix b/pkgs/applications/emulators/libretro/cores/snes9x.nix
index d2031ec06789..d206e6afbe98 100644
--- a/pkgs/applications/emulators/libretro/cores/snes9x.nix
+++ b/pkgs/applications/emulators/libretro/cores/snes9x.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "snes9x";
-  version = "0-unstable-2025-05-03";
+  version = "0-unstable-2025-06-13";
 
   src = fetchFromGitHub {
     owner = "snes9xgit";
     repo = "snes9x";
-    rev = "97bc6b08b1da511fa449ecb412ca74fa54f4a3fb";
-    hash = "sha256-BZTpQACkjFxk9QsDievu8NHYkJiRAQ0jAuD4LlkrZ7A=";
+    rev = "a93dd67c516061c3390506eb26e0457a264f86b6";
+    hash = "sha256-IOxYhDkrd9TgzEGiCM2HQxUiTv3Icmc0JE6216PqbYg=";
   };
 
   makefile = "Makefile";
