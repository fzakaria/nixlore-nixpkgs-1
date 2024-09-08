From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] python3Packages.cython: reorder input set
Date: Sun, 08 Sep 2024 19:28:03 +0000
Message-ID: <340579.patch.7e4ac86aa71e@nixpkgs.nixlore.dev>
In-Reply-To: <340579@nixpkgs.nixlore.dev>
References: <340579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340579/commits/7e4ac86aa71e437c52f9848e660a492b9eae8612
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cython/default.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index 2d3333ecec6a..1e26e490766e 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -1,17 +1,15 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchPypi,
-  setuptools,
-  python,
-  pkg-config,
   gdb,
-  numpy,
   ncurses,
-
-  # Reverse dependency
-  sage,
+  numpy,
+  pkg-config,
+  python,
+  sage, # Reverse dependency
+  setuptools,
+  stdenv,
 }:
 
 let
