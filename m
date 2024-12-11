From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_ocamlPackages.utop:_2.14.0_=E2=86=92_2.15.0?=
Date: Wed, 11 Dec 2024 03:20:57 +0000
Message-ID: <364101.patch.265898b54602@nixpkgs.nixlore.dev>
In-Reply-To: <364101@nixpkgs.nixlore.dev>
References: <364101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364101/commits/265898b54602e3018a3dd807f241423cf73f8dbf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit de031286612961febfb0ef0fd76a4608eff64b0c)
---
 pkgs/development/tools/ocaml/utop/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/ocaml/utop/default.nix b/pkgs/development/tools/ocaml/utop/default.nix
index 7c92c1acdd22..29c44bb08bbc 100644
--- a/pkgs/development/tools/ocaml/utop/default.nix
+++ b/pkgs/development/tools/ocaml/utop/default.nix
@@ -6,14 +6,14 @@
 buildDunePackage rec {
   pname = "utop";
 
-  version = "2.14.0";
+  version = "2.15.0";
   propagatedBuildInputs = [ findlib lambda-term xdg zed logs ];
 
   minimalOCamlVersion = "4.11";
 
   src = fetchurl {
-    url = "https://github.com/ocaml-community/utop/releases/download/${version}/utop-${version}.tbz";
-    sha256 = "sha256-D9WpvFtFhSSnFGOh/gzRb5t74TZzrjAxGLchbg0nO6k=";
+    url = "https://github.com/ocaml-community/utop/releases/download/${version}/utop-${version}.tar.gz";
+    hash = "sha256-dlneoKf3pbFuMAJO5oFEUXn4wPh2MOXNrlVCgNrNb6w=";
   };
 
   nativeBuildInputs = [ makeWrapper cppo ];
