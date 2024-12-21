From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugin: move to openexr_3
Date: Sat, 21 Dec 2024 12:31:51 +0000
Message-ID: <367087.patch.65778e040c29@nixpkgs.nixlore.dev>
In-Reply-To: <367087@nixpkgs.nixlore.dev>
References: <367087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367087/commits/65778e040c2932b5d379c419de57611547b7e809
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenEXR 2 is EOL.
---
 pkgs/applications/graphics/hugin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/hugin/default.nix b/pkgs/applications/graphics/hugin/default.nix
index 7e79fe18eb73..16d4cc923b5f 100644
--- a/pkgs/applications/graphics/hugin/default.nix
+++ b/pkgs/applications/graphics/hugin/default.nix
@@ -25,7 +25,7 @@
 , libXmu
 , libGLU
 , libGL
-, openexr
+, openexr_3
 , panotools
 , perlPackages
 , sqlite
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     libXmu
     libGLU
     libGL
-    openexr
+    openexr_3
     panotools
     sqlite
     vigra
