From: "Mutsuha Asada" <me@momee.mt>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages.bitwuzla-cxx: 0.6.1 -> 0.8.0 Changelog: https://github.com/bitwuzla/ocaml-bitwuzla/releases/tag/0.8.0 Diff: https://github.com/bitwuzla/ocaml-bitwuzla/compare/0.6.1...0.8.0
Date: Sat, 07 Jun 2025 07:27:51 +0000
Message-ID: <414671.patch.87bba6d238f8@nixpkgs.nixlore.dev>
In-Reply-To: <414671@nixpkgs.nixlore.dev>
References: <414671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414671/commits/87bba6d238f8d02dbc3109a1ba92a54a241644c1
X-GitHub-Login: momeemt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/ocaml-modules/bitwuzla-cxx/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix b/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix
index 873394f1c01a..63fa0fe756b1 100644
--- a/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix
+++ b/pkgs/development/ocaml-modules/bitwuzla-cxx/default.nix
@@ -5,19 +5,15 @@
   zarith,
 }:
 
-let
-  version = "0.6.1";
-in
-
-buildDunePackage {
+buildDunePackage rec {
   pname = "bitwuzla-cxx";
-  inherit version;
+  version = "0.8.0";
 
   minimalOCamlVersion = "4.12";
 
   src = fetchurl {
     url = "https://github.com/bitwuzla/ocaml-bitwuzla/releases/download/${version}/bitwuzla-cxx-${version}.tbz";
-    hash = "sha256-QgZy0a4QPVkgiB+lhEw40pE9TeuOOeMowtUb0F+BN6c=";
+    hash = "sha256-t8Vgbiec5m6CYV8bINJqs6uhx0YAJcRZeaWRGNoD6AQ=";
   };
 
   propagatedBuildInputs = [ zarith ];
