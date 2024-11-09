From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] gdal: remove unnecessary disabled tests
Date: Sat, 09 Nov 2024 14:51:45 +0000
Message-ID: <354783.patch.15b9239b0913@nixpkgs.nixlore.dev>
In-Reply-To: <354783@nixpkgs.nixlore.dev>
References: <354783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354783/commits/15b9239b091307d0d319d46f7adf75e9153f179f
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Were fixed in previous versions.
---
 pkgs/development/libraries/gdal/default.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index 2085d2f2e14e..a339951b7294 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -285,12 +285,6 @@ stdenv.mkDerivation (finalAttrs: {
       "test_sentinel2_zipped"
       # tries to call unwrapped executable
       "test_SetPROJAuxDbPaths"
-      # fixed and renamed in 3.8.0RC1
-      # https://github.com/OSGeo/gdal/commit/c8b471ca1e6318866ff668d2b57bb6f076e3ae29
-      "test_visoss_6"
-      # failing with PROJ 9.3.1
-      # https://github.com/OSGeo/gdal/issues/8908
-      "test_osr_esri_28"
       # failing for unknown reason
       # https://github.com/OSGeo/gdal/pull/10806#issuecomment-2362054085
       "test_ogr_gmlas_billion_laugh"
