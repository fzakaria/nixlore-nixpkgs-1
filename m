From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/15] gdal: swig -> swig4
Date: Tue, 27 Aug 2024 01:12:24 +0000
Message-ID: <337609.patch.e2ddfac786ee@nixpkgs.nixlore.dev>
In-Reply-To: <337609@nixpkgs.nixlore.dev>
References: <337609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337609/commits/e2ddfac786ee3fd3fdca57aac5cf0f4960dfd506
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gdal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gdal/default.nix b/pkgs/development/libraries/gdal/default.nix
index cf2ff67acf41..ad908a19311a 100644
--- a/pkgs/development/libraries/gdal/default.nix
+++ b/pkgs/development/libraries/gdal/default.nix
@@ -24,7 +24,7 @@
 , graphviz
 , pkg-config
 , python3
-, swig
+, swig4
 , armadillo
 , arrow-cpp
 , c-blosc
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     python3.pkgs.setuptools
     python3.pkgs.wrapPython
-    swig
+    swig4
   ] ++ lib.optionals useJava [ ant jdk ];
 
   cmakeFlags = [
