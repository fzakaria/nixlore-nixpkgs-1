From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.batteries: 3.8.0 -> 3.9.0
Date: Wed, 01 Jan 2025 12:55:42 +0000
Message-ID: <369946.patch.4e294c22a472@nixpkgs.nixlore.dev>
In-Reply-To: <369946@nixpkgs.nixlore.dev>
References: <369946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369946/commits/4e294c22a4728f0d8be213d547888a790033c1eb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/batteries/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/batteries/default.nix b/pkgs/development/ocaml-modules/batteries/default.nix
index d68466731613..3b2da021c212 100644
--- a/pkgs/development/ocaml-modules/batteries/default.nix
+++ b/pkgs/development/ocaml-modules/batteries/default.nix
@@ -12,7 +12,7 @@
 
 buildDunePackage rec {
   pname = "batteries";
-  version = "3.8.0";
+  version = "3.9.0";
 
   minimalOCamlVersion = "4.05";
 
@@ -20,7 +20,7 @@ buildDunePackage rec {
     owner = "ocaml-batteries-team";
     repo = "batteries-included";
     rev = "v${version}";
-    hash = "sha256-Ixqfo2F4VftrIVF8oBOx/rSiJZppiwXOjVQ3Tcelxac=";
+    hash = "sha256-+PGfExdvp3WyX1s8dLTBYp1SoUOBkzrxyqMUuaW6Bto=";
   };
 
   nativeCheckInputs = [ qtest ];
