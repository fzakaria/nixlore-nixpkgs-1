From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] blender: unpin openimageio
Date: Tue, 08 Jul 2025 19:35:12 +0000
Message-ID: <423590.patch.ade1c6ec36b9@nixpkgs.nixlore.dev>
In-Reply-To: <423590@nixpkgs.nixlore.dev>
References: <423590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423590/commits/ade1c6ec36b941f3be8471be567ce520d8e0c16c
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/bl/blender/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index dbc625085c3d..11e9b3a0fe91 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -58,7 +58,7 @@
   opencolorio,
   openexr,
   openimagedenoise,
-  openimageio_2,
+  openimageio,
   openjpeg,
   openpgl,
   opensubdiv,
@@ -250,7 +250,7 @@ stdenv'.mkDerivation (finalAttrs: {
     (manifold.override { tbb_2021 = tbb; })
     opencolorio
     openexr
-    openimageio_2
+    openimageio
     openjpeg
     (openpgl.override { inherit tbb; })
     (opensubdiv.override { inherit cudaSupport; })
