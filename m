From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.mesen: 0-unstable-2024-06-09 -> 0.9.9-unstable-2024-10-21
Date: Tue, 10 Dec 2024 21:14:40 +0000
Message-ID: <364038.patch.654ea9711261@nixpkgs.nixlore.dev>
In-Reply-To: <364038@nixpkgs.nixlore.dev>
References: <364038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364038/commits/654ea971126155566c22d1fa086ca232bfa7a863
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/mesen.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/mesen.nix b/pkgs/applications/emulators/libretro/cores/mesen.nix
index 3c6c9bb9399e..db70f2dcd62a 100644
--- a/pkgs/applications/emulators/libretro/cores/mesen.nix
+++ b/pkgs/applications/emulators/libretro/cores/mesen.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "mesen";
-  version = "0-unstable-2024-06-09";
+  version = "0.9.9-unstable-2024-10-21";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "mesen";
-    rev = "91db6be681f70b2080525c267af6132555323ea1";
-    hash = "sha256-rw/bwHaeglO/DPeOCFHAWF5Y5DXVKiteO4bWZjTB4rI=";
+    rev = "791c5e8153ee6e29691d45b5df2cf1151ff416f9";
+    hash = "sha256-PEEGJsyT+D/JwBxH2H9OY2MwaGt1i+1kmDZUT6zROic=";
   };
 
   makefile = "Makefile";
