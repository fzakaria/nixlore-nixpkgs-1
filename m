From: "Keto" <therealketo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] galaxis: 1.10 -> 1.11
Date: Sun, 03 Mar 2024 00:02:42 +0000
Message-ID: <292918.patch.36177b257e95@nixpkgs.nixlore.dev>
In-Reply-To: <292918@nixpkgs.nixlore.dev>
References: <292918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292918/commits/36177b257e958c4730d93d57550518ee56669de7
X-GitHub-Login: TheRealKeto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/galaxis/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/games/galaxis/default.nix b/pkgs/games/galaxis/default.nix
index a3847e73c8da..f5a343199678 100644
--- a/pkgs/games/galaxis/default.nix
+++ b/pkgs/games/galaxis/default.nix
@@ -1,17 +1,17 @@
-{ lib, stdenv, fetchurl, ncurses, xmlto }:
+{ lib, stdenv, fetchurl, ncurses }:
 
 with lib;
 stdenv.mkDerivation rec {
 
   pname = "galaxis";
-  version = "1.10";
+  version = "1.11";
 
-  src = fetchurl{
+  src = fetchurl {
     url = "http://www.catb.org/~esr/galaxis/${pname}-${version}.tar.gz";
-    sha256 = "1181x3z4r0794v2bkpigb5fablw1nayj42wvhy2am79p7j1iqq5r";
+    sha256 = "1d3qaiqd8qik622g9c27n73iw28mvj02ag30bn3z4qzpkz5grycc";
   };
 
-  buildInputs = [ ncurses xmlto ];
+  buildInputs = [ ncurses ];
 
   patchPhase = ''
     sed -i\
