From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openimageio: build with openexr 3
Date: Tue, 09 Jan 2024 23:32:53 +0000
Message-ID: <279929.patch.f44bf909b037@nixpkgs.nixlore.dev>
In-Reply-To: <279929@nixpkgs.nixlore.dev>
References: <279929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279929/commits/f44bf909b037fb6fd380c81c62d822e0c79f1866
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ilmbase is replaced by Imath (propagated from openexr_3)

See the following upstream change from 2020 on OpenEXR 3.x support: https://github.com/AcademySoftwareFoundation/OpenImageIO/commit/6313484e35765df1adf8f40c217cebc4c9d9d954#diff-40f1f520160b8fecd67891ee24b54add91856f733ece4bae0c3896adb00452af
---
 pkgs/development/libraries/openimageio/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/openimageio/default.nix b/pkgs/development/libraries/openimageio/default.nix
index f2e98e0d34b6..c197bceefaa9 100644
--- a/pkgs/development/libraries/openimageio/default.nix
+++ b/pkgs/development/libraries/openimageio/default.nix
@@ -3,12 +3,11 @@
 , boost
 , cmake
 , giflib
-, ilmbase
 , libjpeg
 , libpng
 , libtiff
 , opencolorio
-, openexr
+, openexr_3
 , robin-map
 , unzip
 , fmt
@@ -41,12 +40,11 @@ stdenv.mkDerivation rec {
   buildInputs = [
     boost
     giflib
-    ilmbase
     libjpeg
     libpng
     libtiff
     opencolorio
-    openexr
+    openexr_3
     robin-map
   ];
 
