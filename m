From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pyopencl: drop pathspec dependency
Date: Sat, 24 Aug 2024 00:20:19 +0000
Message-ID: <336897.patch.1ea218163e74@nixpkgs.nixlore.dev>
In-Reply-To: <336897@nixpkgs.nixlore.dev>
References: <336897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336897/commits/1ea218163e74bb8ab97b61f3c129417a55f496c7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a build-time dependency that is provided through scikit-build-core.
---
 pkgs/development/python-modules/pyopencl/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopencl/default.nix b/pkgs/development/python-modules/pyopencl/default.nix
index ab6440d0252f..7a0e475a0058 100644
--- a/pkgs/development/python-modules/pyopencl/default.nix
+++ b/pkgs/development/python-modules/pyopencl/default.nix
@@ -7,7 +7,6 @@
   # build-system
   cmake,
   scikit-build-core,
-  pathspec,
   ninja,
   nanobind,
 
@@ -45,7 +44,6 @@ buildPythonPackage rec {
     nanobind
     ninja
     numpy
-    pathspec
     scikit-build-core
   ];
 
