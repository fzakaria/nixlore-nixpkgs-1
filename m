From: "Kait Lam" <39479354+katrinafyi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] remove insignificant fields
Date: Tue, 24 Sep 2024 05:43:53 +0000
Message-ID: <344136.patch.c0437071dda6@nixpkgs.nixlore.dev>
In-Reply-To: <344136@nixpkgs.nixlore.dev>
References: <344136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344136/commits/c0437071dda619f305610358dd170fd277a9c85e
X-GitHub-Login: katrinafyi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/mlbdd/default.nix | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/development/ocaml-modules/mlbdd/default.nix b/pkgs/development/ocaml-modules/mlbdd/default.nix
index 124170bfd9eb..0392597c2f3b 100644
--- a/pkgs/development/ocaml-modules/mlbdd/default.nix
+++ b/pkgs/development/ocaml-modules/mlbdd/default.nix
@@ -19,18 +19,9 @@ buildDunePackage {
   };
 
   checkInputs = [ ounit ];
-  nativeCheckInputs = [ ];
-  buildInputs = [ ];
-  nativeBuildInputs = [ ];
-  propagatedBuildInputs = [ ];
 
   doCheck = true;
 
-  outputs = [
-    "out"
-    "dev"
-  ];
-
   meta = {
     homepage = "https://github.com/arlencox/mlbdd";
     description = "A not-quite-so-simple Binary Decision Diagrams implementation for OCaml";
