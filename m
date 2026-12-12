From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] libretro.virtualjaguar: 3.13.1 -> 3.15.0
Date: Sat, 12 Dec 2026 01:15:44 +0000
Message-ID: <601119.patch.e43d38cbb88f@nixpkgs.nixlore.dev>
In-Reply-To: <601119@nixpkgs.nixlore.dev>
References: <601119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601119/commits/e43d38cbb88f66deabe959c1a4dc4be7e932933d
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix b/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix
index b4b0953f9bdb..405c6dc69b26 100644
--- a/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/virtualjaguar.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore (finalAttrs: {
   core = "virtualjaguar";
-  version = "3.13.1";
+  version = "3.15.0";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "virtualjaguar-libretro";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dF+uUy32ycieE+scQXfCMNzLqhW1Sad+4myR031J+rY=";
+    hash = "sha256-750pqv93fecurroiq/k5gVDzUowifnYSugDV2SXhSH4=";
   };
 
   postPatch = ''
