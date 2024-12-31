From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.gpsp: 0-unstable-2024-09-18 -> 0-unstable-2024-12-26
Date: Tue, 31 Dec 2024 19:06:13 +0000
Message-ID: <369749.patch.973ae3ebac75@nixpkgs.nixlore.dev>
In-Reply-To: <369749@nixpkgs.nixlore.dev>
References: <369749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369749/commits/973ae3ebac75ef6a00c143c974c3c2af82fbe06c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/gpsp.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/gpsp.nix b/pkgs/applications/emulators/libretro/cores/gpsp.nix
index cd4c55e916c6..eb93437d04cd 100644
--- a/pkgs/applications/emulators/libretro/cores/gpsp.nix
+++ b/pkgs/applications/emulators/libretro/cores/gpsp.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "gpsp";
-  version = "0-unstable-2024-09-18";
+  version = "0-unstable-2024-12-26";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "gpsp";
-    rev = "36061caf8cc5e15c3c92fb772b6b8560c7c59ec7";
-    hash = "sha256-o36OUdgm7p+rAMN6R2e2Lqi4oBLTyxziw7Lr20ERBg0=";
+    rev = "66ced08c693094f2eaefed5e11bd596c41028959";
+    hash = "sha256-gXk9T62wns7QixY98RSjfM/OW6SfH8N3NcjZ328WSAM=";
   };
 
   makefile = "Makefile";
