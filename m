From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.pcsx2: 0-unstable-2025-07-03 -> 0-unstable-2025-07-11
Date: Sun, 13 Jul 2025 12:03:01 +0000
Message-ID: <424813.patch.a1a2110485f4@nixpkgs.nixlore.dev>
In-Reply-To: <424813@nixpkgs.nixlore.dev>
References: <424813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424813/commits/a1a2110485f49000acb2e3cd59b85ef3130d8a1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/pcsx2.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/pcsx2.nix b/pkgs/applications/emulators/libretro/cores/pcsx2.nix
index d4d618ca9883..f0623cf2d6b5 100644
--- a/pkgs/applications/emulators/libretro/cores/pcsx2.nix
+++ b/pkgs/applications/emulators/libretro/cores/pcsx2.nix
@@ -11,13 +11,13 @@
 }:
 mkLibretroCore {
   core = "pcsx2";
-  version = "0-unstable-2025-07-03";
+  version = "0-unstable-2025-07-11";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "ps2";
-    rev = "f8c9740897cbba47ee5ecda9f1c34d73daf81379";
-    hash = "sha256-2/CYjilppD/7o3G4kNMUTbEP91DQYct0ojHwShNy8cw=";
+    rev = "553770c8d886acb12ff43d06b83215f46be89acc";
+    hash = "sha256-C2uASKAol7PB3TEdLPCHlcUdRcaYlFwngnviY3rBklE=";
     fetchSubmodules = true;
   };
 
