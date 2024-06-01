From: "Vonfry" <mail@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] sbclPackages.nkeymaps: 1.1.1 -> 1.1.1-unstable-2024-03-25
Date: Sat, 01 Jun 2024 13:38:59 +0000
Message-ID: <316427.patch.bbbc3f65980b@nixpkgs.nixlore.dev>
In-Reply-To: <316427@nixpkgs.nixlore.dev>
References: <316427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/316427/commits/bbbc3f65980bea26b5beac64bfa0156a03495523
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/lisp-modules/packages.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/lisp-modules/packages.nix b/pkgs/development/lisp-modules/packages.nix
index 88762816f2c5..8c03308c3395 100644
--- a/pkgs/development/lisp-modules/packages.nix
+++ b/pkgs/development/lisp-modules/packages.nix
@@ -336,14 +336,14 @@ let
     lispLibs = with self; [ bordeaux-threads closer-mop serapeum ];
   };
 
-  nkeymaps = build-asdf-system rec {
+  nkeymaps = build-asdf-system {
     pname = "nkeymaps";
-    version = "1.1.1";
+    version = "1.1.1-unstable-2024-03-25";
     src = pkgs.fetchFromGitHub {
       owner = "atlas-engineer";
       repo = "nkeymaps";
-      rev = version;
-      hash = "sha256-/t85Yh4EvnSyIM6xeDBLmfVz3wddmavInXzeYafNMJ0=";
+      rev = "e2a69a9c32fe701ac2ab8fd2385e2d57f849f26c";
+      hash = "sha256-WZ4EWKCX630xmG7WaV1I8pOln0QXhXpzWB11XkP00jo=";
     };
     lispLibs = with self; [ alexandria fset trivial-package-local-nicknames
                             str ];
