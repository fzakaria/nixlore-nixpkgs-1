From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vigra: move to openexr_3
Date: Mon, 20 Jan 2025 22:11:01 +0000
Message-ID: <375389.patch.ced53714c12e@nixpkgs.nixlore.dev>
In-Reply-To: <375389@nixpkgs.nixlore.dev>
References: <375389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375389/commits/ced53714c12e5910c869501f701cb802209925d7
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OpenEXR 2 is not maintained anymore.
---
 pkgs/development/libraries/vigra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/vigra/default.nix b/pkgs/development/libraries/vigra/default.nix
index 34bd608de8e2..034d3ee03182 100644
--- a/pkgs/development/libraries/vigra/default.nix
+++ b/pkgs/development/libraries/vigra/default.nix
@@ -11,7 +11,7 @@
   libjpeg,
   libpng,
   libtiff,
-  openexr,
+  openexr_3,
   python3,
 }:
 
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     libjpeg
     libpng
     libtiff
-    openexr
+    openexr_3
     python
   ];
 
