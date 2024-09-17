From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] changelog-d: 1.0 -> 1.0.1
Date: Tue, 17 Sep 2024 11:25:34 +0000
Message-ID: <342513.patch.b5947443fa9f@nixpkgs.nixlore.dev>
In-Reply-To: <342513@nixpkgs.nixlore.dev>
References: <342513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342513/commits/b5947443fa9f743908c09a2c4bb1edda71353127
X-GitHub-Login: zilti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release: https://codeberg.org/fgaz/changelog-d/releases/tag/v1.0.1
(cherry picked from commit a750f6c5886bcd1b838c1d82ea1d54a7242166b4)
---
 pkgs/development/misc/haskell/changelog-d/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/misc/haskell/changelog-d/default.nix b/pkgs/development/misc/haskell/changelog-d/default.nix
index 8f44ed950067..90903e0aae20 100644
--- a/pkgs/development/misc/haskell/changelog-d/default.nix
+++ b/pkgs/development/misc/haskell/changelog-d/default.nix
@@ -5,13 +5,13 @@
 }:
 mkDerivation rec {
   pname = "changelog-d";
-  version = "1.0";
+  version = "1.0.1";
   src = fetchFromGitea {
     domain = "codeberg.org";
     owner = "fgaz";
     repo = "changelog-d";
     rev = "v${version}";
-    hash = "sha256-cXczIJb5z+Obq13F90oWcgSN1JAVqRWWw4jp2HT5G5Y=";
+    hash = "sha256-4TbZD4pXP/5q+t3rTcdCsY5APWIcxhCMM+WsNO/6ke4=";
   };
   isLibrary = false;
   isExecutable = true;
