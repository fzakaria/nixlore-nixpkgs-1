From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.uutf: 1.0.3 -> 1.0.4
Date: Fri, 14 Mar 2025 03:55:08 +0000
Message-ID: <389720.patch.66981f171367@nixpkgs.nixlore.dev>
In-Reply-To: <389720@nixpkgs.nixlore.dev>
References: <389720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389720/commits/66981f171367c83a3a3371ad9e52747811826a27
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/uutf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/uutf/default.nix b/pkgs/development/ocaml-modules/uutf/default.nix
index 0908650560b8..63bb87d69d39 100644
--- a/pkgs/development/ocaml-modules/uutf/default.nix
+++ b/pkgs/development/ocaml-modules/uutf/default.nix
@@ -19,11 +19,11 @@ lib.throwIfNot (lib.versionAtLeast ocaml.version "4.03")
   stdenv.mkDerivation
   rec {
     name = "ocaml${ocaml.version}-${pname}-${version}";
-    version = "1.0.3";
+    version = "1.0.4";
 
     src = fetchurl {
       url = "https://erratique.ch/software/${pname}/releases/${pname}-${version}.tbz";
-      sha256 = "sha256-h3KlYT0ecCmM4U3zMkGjaF8h5O9r20zwP+mF+x7KBWg=";
+      sha256 = "sha256-p6V45q+RSaiJThjjtHWchWWTemnGyaznowu/BIRhnKg=";
     };
 
     nativeBuildInputs = [
