From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] superiotool: 25.03 -> 25.06
Date: Sun, 06 Jul 2025 00:42:50 +0000
Message-ID: <422821.patch.ebdb343c8cfb@nixpkgs.nixlore.dev>
In-Reply-To: <422821@nixpkgs.nixlore.dev>
References: <422821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422821/commits/ebdb343c8cfb387ab39644c9733484c79eb9b2d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreboot-utils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/coreboot-utils/default.nix b/pkgs/tools/misc/coreboot-utils/default.nix
index 88128bedb4eb..1b5567cc00d9 100644
--- a/pkgs/tools/misc/coreboot-utils/default.nix
+++ b/pkgs/tools/misc/coreboot-utils/default.nix
@@ -16,7 +16,7 @@
 }:
 
 let
-  version = "25.03";
+  version = "25.06";
 
   commonMeta = {
     description = "Various coreboot-related tools";
@@ -46,7 +46,7 @@ let
         src = fetchgit {
           url = "https://review.coreboot.org/coreboot";
           rev = finalAttrs.version;
-          hash = "sha256-tsNdsH+GxjLUTd7KXHMZUTNTIAWeKJ3BNy1Lehjo8Eo=";
+          hash = "sha256-D7W8LtL6eeaKiRYoxVkcjeZ2aMIEXCvNakVtexe0mG8=";
         };
 
         enableParallelBuilding = true;
