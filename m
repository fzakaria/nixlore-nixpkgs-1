From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] andika: 6.200 -> 7.000
Date: Mon, 09 Jun 2025 12:45:19 +0000
Message-ID: <415302.patch.11bdcf441ffc@nixpkgs.nixlore.dev>
In-Reply-To: <415302@nixpkgs.nixlore.dev>
References: <415302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/415302/commits/11bdcf441ffc801837438e8d2aedae2a68562c20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/andika/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/andika/package.nix b/pkgs/by-name/an/andika/package.nix
index 8d39ab9ed109..4b339b2a6a98 100644
--- a/pkgs/by-name/an/andika/package.nix
+++ b/pkgs/by-name/an/andika/package.nix
@@ -6,11 +6,11 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "andika";
-  version = "6.200";
+  version = "7.000";
 
   src = fetchzip {
     url = "https://software.sil.org/downloads/r/andika/Andika-${version}.zip";
-    hash = "sha256-Ge+Yq3+1IJ+mXhjw7Vtpu5DIWiMfwOdEH/S1RSzYh3A=";
+    hash = "sha256-46kbzFxNEpSuqyUwpScnxxgZi1dJlwK+AUkdULcinok=";
   };
 
   installPhase = ''
