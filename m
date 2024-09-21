From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] saga: 9.3.2 -> 9.5.1
Date: Sat, 21 Sep 2024 13:48:38 +0000
Message-ID: <343504.patch.98d3153bf6af@nixpkgs.nixlore.dev>
In-Reply-To: <343504@nixpkgs.nixlore.dev>
References: <343504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343504/commits/98d3153bf6af7fce4399c9b6d55f184294984899
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/saga/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sa/saga/package.nix b/pkgs/by-name/sa/saga/package.nix
index ae4670a002bb..86ec37bc1349 100644
--- a/pkgs/by-name/sa/saga/package.nix
+++ b/pkgs/by-name/sa/saga/package.nix
@@ -16,6 +16,7 @@
 , libharu
 , opencv
 , vigra
+, pdal
 , postgresql
 , darwin
 , unixODBC
@@ -31,11 +32,11 @@
 
 stdenv.mkDerivation rec {
   pname = "saga";
-  version = "9.3.2";
+  version = "9.5.1";
 
   src = fetchurl {
     url = "mirror://sourceforge/saga-gis/saga-${version}.tar.gz";
-    hash = "sha256-741O6C7amxSnOOTledF0izmVhiT79tFI4+EOtpNqP2Q=";
+    hash = "sha256-6rdtEpHxbSqJDWf7+jRx0IAS3tCQ5NioqskTVkhpSQo=";
   };
 
   sourceRoot = "saga-${version}/saga-gis";
@@ -53,6 +54,7 @@ stdenv.mkDerivation rec {
     hdf5
     gdal
     wxGTK32
+    pdal
     proj
     libharu
     opencv
