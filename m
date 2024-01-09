From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opencolorio: remove ilmbase from inputs
Date: Tue, 09 Jan 2024 23:24:18 +0000
Message-ID: <279925.patch.51a82396e070@nixpkgs.nixlore.dev>
In-Reply-To: <279925@nixpkgs.nixlore.dev>
References: <279925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279925/commits/51a82396e070828273df06363412000014d55054
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Imath is used *instead of* Ilmbase. See https://github.com/AcademySoftwareFoundation/OpenColorIO/commit/ea4300aeb9af58d694c0bb408680f12950bd6c7e
---
 pkgs/development/libraries/opencolorio/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/libraries/opencolorio/default.nix b/pkgs/development/libraries/opencolorio/default.nix
index 9b5018ef4182..21f50a6fe8a3 100644
--- a/pkgs/development/libraries/opencolorio/default.nix
+++ b/pkgs/development/libraries/opencolorio/default.nix
@@ -5,7 +5,6 @@
 , cmake
 , expat
 , yaml-cpp
-, ilmbase
 , pystring
 , imath
 , minizip-ng
@@ -60,7 +59,6 @@ stdenv.mkDerivation rec {
   buildInputs = [
     expat
     yaml-cpp
-    ilmbase
     pystring
     imath
     minizip-ng
