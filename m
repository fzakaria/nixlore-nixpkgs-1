From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goffice: 0.10.57 -> 0.10.59
Date: Wed, 05 Mar 2025 05:12:31 +0000
Message-ID: <387177.patch.7cb1181f4176@nixpkgs.nixlore.dev>
In-Reply-To: <387177@nixpkgs.nixlore.dev>
References: <387177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387177/commits/7cb1181f4176e1bdbf4e48ec991a946ae4dbae7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goffice/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goffice/package.nix b/pkgs/by-name/go/goffice/package.nix
index b578372332e6..612c2534dc51 100644
--- a/pkgs/by-name/go/goffice/package.nix
+++ b/pkgs/by-name/go/goffice/package.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation rec {
   pname = "goffice";
-  version = "0.10.57";
+  version = "0.10.59";
 
   outputs = [
     "out"
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    hash = "sha256-Zr/X4x0vZ1bVpiw2cDg8u6ArPLTBBClQGSqAG3Kjyas=";
+    hash = "sha256-sI9xczJVlLcfu+pHajC1sxIMPa3/XAom0UDk5SSRZiI=";
   };
 
   nativeBuildInputs = [
