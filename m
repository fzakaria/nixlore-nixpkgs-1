From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella: 0-unstable-2025-04-19 -> 0-unstable-2025-04-29
Date: Wed, 07 May 2025 04:31:27 +0000
Message-ID: <404832.patch.8019b06416b4@nixpkgs.nixlore.dev>
In-Reply-To: <404832@nixpkgs.nixlore.dev>
References: <404832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404832/commits/8019b06416b4ffcc35839c1f27a4445a3e56e72b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/stella.nix b/pkgs/applications/emulators/libretro/cores/stella.nix
index 374a4b30b6ed..3e3198363b4a 100644
--- a/pkgs/applications/emulators/libretro/cores/stella.nix
+++ b/pkgs/applications/emulators/libretro/cores/stella.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "0-unstable-2025-04-19";
+  version = "0-unstable-2025-04-29";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "7b5c19ff5e28dfeb814e912d028cb34b53c01f10";
-    hash = "sha256-RdRdmvUZB1jGgeuNBGhqztZadag0/8USTjtTAKjaxSo=";
+    rev = "e13b683c5236adf8560613a883a0af8841ee49cb";
+    hash = "sha256-0kAxCVcVMz6pxScVZhEvPWIHj29cO9xoI1bhgyXUMvU=";
   };
 
   makefile = "Makefile";
