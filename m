From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdevil: move to openexr_3
Date: Mon, 20 Jan 2025 22:01:37 +0000
Message-ID: <375386.patch.e0aadd1072a7@nixpkgs.nixlore.dev>
In-Reply-To: <375386@nixpkgs.nixlore.dev>
References: <375386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375386/commits/e0aadd1072a7247737c575eec2ff334c1a3c5544
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenEXR 2 is not maintained anymore.
---
 pkgs/development/libraries/libdevil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libdevil/default.nix b/pkgs/development/libraries/libdevil/default.nix
index e36402b68b5a..997fb3025a03 100644
--- a/pkgs/development/libraries/libdevil/default.nix
+++ b/pkgs/development/libraries/libdevil/default.nix
@@ -8,7 +8,7 @@
   libmng,
   lcms1,
   libtiff,
-  openexr,
+  openexr_3,
   libGL,
   libX11,
   pkg-config,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
       libmng
       lcms1
       libtiff
-      openexr
+      openexr_3
     ]
     ++ lib.optionals withXorg [
       libX11
