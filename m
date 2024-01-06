From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/20] darktable: fix build with openexr 3
Date: Sat, 06 Jan 2024 03:19:59 +0000
Message-ID: <279061.patch.b9e48659c8b4@nixpkgs.nixlore.dev>
In-Reply-To: <279061@nixpkgs.nixlore.dev>
References: <279061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279061/commits/b9e48659c8b497ea1f9555d4926eadd7282ea57e
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/darktable/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/graphics/darktable/default.nix b/pkgs/applications/graphics/darktable/default.nix
index 8983b14cb446..f9c35a338234 100644
--- a/pkgs/applications/graphics/darktable/default.nix
+++ b/pkgs/applications/graphics/darktable/default.nix
@@ -14,7 +14,6 @@
 , exiv2
 , glib
 , glib-networking
-, ilmbase
 , gtk3
 , intltool
 , lcms2
@@ -27,7 +26,7 @@
 , librsvg
 , libtiff
 , libjxl
-, openexr_3
+, openexr
 , osm-gps-map
 , pkg-config
 , sqlite
@@ -73,7 +72,6 @@ stdenv.mkDerivation rec {
     glib
     glib-networking
     gtk3
-    ilmbase
     lcms2
     lensfun
     libexif
@@ -83,7 +81,7 @@ stdenv.mkDerivation rec {
     librsvg
     libtiff
     libjxl
-    openexr_3
+    openexr
     sqlite
     libxslt
     libsoup
