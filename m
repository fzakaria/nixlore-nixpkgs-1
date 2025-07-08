From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] embree2: unpin openimageio
Date: Tue, 08 Jul 2025 19:35:14 +0000
Message-ID: <423590.patch.77e5b4329024@nixpkgs.nixlore.dev>
In-Reply-To: <423590@nixpkgs.nixlore.dev>
References: <423590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423590/commits/77e5b4329024605e02d3941f53121dc8589b0deb
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/development/libraries/embree/2.x.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/embree/2.x.nix b/pkgs/development/libraries/embree/2.x.nix
index 05764262a979..6ec8f1040769 100644
--- a/pkgs/development/libraries/embree/2.x.nix
+++ b/pkgs/development/libraries/embree/2.x.nix
@@ -7,7 +7,7 @@
   ispc,
   tbb_2020,
   glfw,
-  openimageio_2,
+  openimageio,
   libjpeg,
   libpng,
   libpthreadstubs,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     # tbb_2021 is not backward compatible
     tbb_2020
     glfw
-    openimageio_2
+    openimageio
     libjpeg
     libpng
     libX11
