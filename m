From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vips: move to openexr_3
Date: Sun, 26 Jan 2025 22:08:59 +0000
Message-ID: <377141.patch.44efde64b8f0@nixpkgs.nixlore.dev>
In-Reply-To: <377141@nixpkgs.nixlore.dev>
References: <377141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377141/commits/44efde64b8f068b84128be3efef0b721748b8e93
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenEXR 2 is no maintained anymore.

(cherry picked from commit da5a0cfeba808bc82fb33ef07eccd350fca9956b)
---
 pkgs/by-name/vi/vips/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 1e9046b72b4e..9473718ffcf1 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -37,7 +37,7 @@
   libtiff,
   libwebp,
   matio,
-  openexr,
+  openexr_3,
   openjpeg,
   openslide,
   pango,
@@ -108,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
       libtiff
       libwebp
       matio
-      openexr
+      openexr_3
       openjpeg
       openslide
       pango
