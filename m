From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hugin: move to openexr_3
Date: Thu, 09 Jan 2025 11:32:55 +0000
Message-ID: <372345.patch.2db2d504972c@nixpkgs.nixlore.dev>
In-Reply-To: <372345@nixpkgs.nixlore.dev>
References: <372345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372345/commits/2db2d504972c418adfb68a2f4feb9072cf2d4174
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenEXR 2 is EOL.

(cherry picked from commit 65778e040c2932b5d379c419de57611547b7e809)
---
 pkgs/applications/graphics/hugin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/hugin/default.nix b/pkgs/applications/graphics/hugin/default.nix
index 3ef74acca7d6..bf169b8ee63a 100644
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
