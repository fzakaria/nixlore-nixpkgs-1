From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.stella: 7.0-unstable-2024-12-09 -> 7.0-unstable-2024-12-18
Date: Fri, 20 Dec 2024 08:48:49 +0000
Message-ID: <366749.patch.685d98a18809@nixpkgs.nixlore.dev>
In-Reply-To: <366749@nixpkgs.nixlore.dev>
References: <366749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366749/commits/685d98a18809ac4df387c144fca3c050179bdc4f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/emulators/libretro/cores/stella.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/stella.nix b/pkgs/applications/emulators/libretro/cores/stella.nix
index 8c06be0d9b0f..29fe66e82530 100644
--- a/pkgs/applications/emulators/libretro/cores/stella.nix
+++ b/pkgs/applications/emulators/libretro/cores/stella.nix
@@ -5,13 +5,13 @@
 }:
 mkLibretroCore {
   core = "stella";
-  version = "7.0-unstable-2024-12-09";
+  version = "7.0-unstable-2024-12-18";
 
   src = fetchFromGitHub {
     owner = "stella-emu";
     repo = "stella";
-    rev = "91417312f1a756a1dac88d1df1cecc7362ff7a44";
-    hash = "sha256-e8b9kCsa5FxyMExqppCX1jE0YmK1T1n8fORBBSvyE54=";
+    rev = "dacf66131c938635a7017de364ba999ebbb35bb7";
+    hash = "sha256-X6haV9SKQn2lnWs5kcNePP9wfz3G3yq/rEIGiPiBTOY=";
   };
 
   makefile = "Makefile";
