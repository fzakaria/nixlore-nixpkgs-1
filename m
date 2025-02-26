From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] qtorganizer-mkcal: 0-unstable-2025-02-14 -> 0-unstable-2025-02-19
Date: Wed, 26 Feb 2025 21:42:01 +0000
Message-ID: <385397.patch.faa80240eea2@nixpkgs.nixlore.dev>
In-Reply-To: <385397@nixpkgs.nixlore.dev>
References: <385397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385397/commits/faa80240eea21bb97b8f55f9bbe50d01ce41ffeb
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtorganizer-mkcal/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/qt/qtorganizer-mkcal/package.nix b/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
index 2b7497545794..fdb57dd262ee 100644
--- a/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
+++ b/pkgs/by-name/qt/qtorganizer-mkcal/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtorganizer-mkcal";
-  version = "0-unstable-2025-02-14";
+  version = "0-unstable-2025-02-19";
 
   src = fetchFromGitHub {
     owner = "dcaliste";
     repo = "qtorganizer-mkcal";
-    rev = "3090565d70ecdfaad2cba57d5a895fa69afd024a";
-    hash = "sha256-ZNAcqjkVf9efP+WWTDr2YFZT+eZdIJAfX45Gm0+Y81A=";
+    rev = "312412de3f810fbedc7c4f27bd33adb2c3fbe967";
+    hash = "sha256-uv2cEs84bM614vg5K+t4vyXas+1b5Jm39tfGSwWj6n0=";
   };
 
   postPatch = ''
@@ -51,10 +51,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontWrapQtApps = true;
 
-  cmakeFlags = [
-    (lib.cmakeBool "INSTALL_TESTS" false)
-  ];
-
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
   preCheck =
