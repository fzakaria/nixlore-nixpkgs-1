From: "Artem Pelenitsyn" <a.pelenitsyn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages: add artem as a maintainer of certain packages
Date: Mon, 21 Oct 2024 18:28:12 +0000
Message-ID: <350301.patch.d50cc0960507@nixpkgs.nixlore.dev>
In-Reply-To: <350301@nixpkgs.nixlore.dev>
References: <350301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350301/commits/d50cc09605071724a9cc6283a09ae11023193b7c
X-GitHub-Login: ulysses4ever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml      | 5 +++++
 pkgs/development/haskell-modules/hackage-packages.nix        | 4 ++++
 2 files changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 15bb0c421782..af90ccd1bbbb 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -196,6 +196,11 @@ package-maintainers:
     - hnix
     - hnix-store-core
     - hnix-store-remote
+  artem:
+    - BNFC-meta
+    - alex-meta
+    - happy-meta
+    - vector-hashtables
   arturcygan:
     - hevm
   athas:
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 885e78c922d2..8439316bbc99 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -1369,6 +1369,7 @@ self: {
        ];
        description = "Deriving Parsers and Quasi-Quoters from BNF Grammars";
        license = lib.licenses.gpl2Only;
+       maintainers = [ lib.maintainers.artem ];
      }) {};
 
   "BPS" = callPackage
@@ -28205,6 +28206,7 @@ self: {
        libraryToolDepends = [ alex happy ];
        description = "Quasi-quoter for Alex lexers";
        license = lib.licenses.bsd3;
+       maintainers = [ lib.maintainers.artem ];
      }) {};
 
   "alex-prelude" = callPackage
@@ -138797,6 +138799,7 @@ self: {
        libraryToolDepends = [ happy ];
        description = "Quasi-quoter for Happy parsers";
        license = lib.licenses.bsd3;
+       maintainers = [ lib.maintainers.artem ];
      }) {};
 
   "happybara" = callPackage
@@ -325853,6 +325856,7 @@ self: {
        ];
        description = "Efficient vector-based mutable hashtables implementation";
        license = lib.licenses.bsd3;
+       maintainers = [ lib.maintainers.artem ];
      }) {};
 
   "vector-heterogenous" = callPackage
