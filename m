From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_052/100]_libpanel:_1.3.0_=E2=86=92_1.3.1?=
Date: Tue, 21 Nov 2023 19:50:40 +0000
Message-ID: <269032.patch.2467c0250002@nixpkgs.nixlore.dev>
In-Reply-To: <269032@nixpkgs.nixlore.dev>
References: <269032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269032/commits/2467c0250002a21a2e2d6952070d07ee90a2d9fa
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/libpanel/-/compare/1.3.0...1.3.1

Fix build as subproject

https://github.com/GNOME/libpanel/commit/d46bf16abd362617634f89f1fd4e23a6dabd7c00

Depend on gio-2.0 instead of glib-2.0:

https://github.com/GNOME/libpanel/commit/f64176717c7b8c1877bc487de51169181111c2bf

Changelog-reviewed-by: Bobby Rong <rjl931189261@126.com>
Changelog-reviewed-by: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/libraries/libpanel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libpanel/default.nix b/pkgs/development/libraries/libpanel/default.nix
index 65831fb25abb..c3009a202a7d 100644
--- a/pkgs/development/libraries/libpanel/default.nix
+++ b/pkgs/development/libraries/libpanel/default.nix
@@ -15,14 +15,14 @@
 
 stdenv.mkDerivation rec {
   pname = "libpanel";
-  version = "1.3.0";
+  version = "1.3.1";
 
   outputs = [ "out" "dev" "devdoc" ];
   outputBin = "dev";
 
   src = fetchurl {
     url = "mirror://gnome/sources/libpanel/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "2mdxFKynhBfsMdhJ1gW9KjWGTBgAevXjRX2cksuRZCA=";
+    sha256 = "UlA4sZMGYiZWSPhKH6C/3A3p/LIzPFSIS98wzEYqHF0=";
   };
 
   nativeBuildInputs = [
