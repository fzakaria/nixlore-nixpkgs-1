From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openusd: propagate opensubdiv
Date: Sat, 24 May 2025 00:54:03 +0000
Message-ID: <410361.patch.139cfe9d0627@nixpkgs.nixlore.dev>
In-Reply-To: <410361@nixpkgs.nixlore.dev>
References: <410361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410361/commits/139cfe9d062747efa027b009a214f057affd6cb2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: qbisi <qbisicwate@gmail.com>
---
 pkgs/development/python-modules/openusd/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openusd/default.nix b/pkgs/development/python-modules/openusd/default.nix
index 6084cca6478e..073a4b1145fc 100644
--- a/pkgs/development/python-modules/openusd/default.nix
+++ b/pkgs/development/python-modules/openusd/default.nix
@@ -121,7 +121,6 @@ buildPythonPackage rec {
       materialx
       opencolorio
       openimageio
-      opensubdiv
       ptex
       tbb
     ]
@@ -139,6 +138,7 @@ buildPythonPackage rec {
       boost
       jinja2
       numpy
+      opensubdiv
       pyopengl
       distutils
     ]
