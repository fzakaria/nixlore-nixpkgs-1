From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gimp: move to openexr_3
Date: Mon, 20 Jan 2025 19:55:17 +0000
Message-ID: <375372.patch.6f3ee2b13265@nixpkgs.nixlore.dev>
In-Reply-To: <375372@nixpkgs.nixlore.dev>
References: <375372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375372/commits/6f3ee2b132651ff4bb0cc96ac8d18e6675a8974e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenEXR 2 is no maintained anymore.

(cherry picked from commit 4208161bb1f3e74d493b3d050ba00d9c9401d4d7)
---
 pkgs/applications/graphics/gimp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 9258defc289d..160e44dc314b 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -45,7 +45,7 @@
   libheif,
   libxslt,
   libgudev,
-  openexr,
+  openexr_3,
   desktopToDarwinBundle,
   AppKit,
   Cocoa,
@@ -127,7 +127,7 @@ stdenv.mkDerivation (finalAttrs: {
       poppler
       poppler_data
       libtiff
-      openexr
+      openexr_3
       libmng
       librsvg
       libwmf
