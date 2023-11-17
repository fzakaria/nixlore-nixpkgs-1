From: "Ivan Mincik" <ivan.mincik@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python3Packages.pygeos: use GEOS 3.11
Date: Fri, 17 Nov 2023 16:00:09 +0000
Message-ID: <268130.patch.8a9d435c4a49@nixpkgs.nixlore.dev>
In-Reply-To: <268130@nixpkgs.nixlore.dev>
References: <268130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268130/commits/8a9d435c4a49c48aeeb233e8f1b93f604c01c19a
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygeos/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pygeos/default.nix b/pkgs/development/python-modules/pygeos/default.nix
index 22f76d36c46d..3a5759dfb67a 100644
--- a/pkgs/development/python-modules/pygeos/default.nix
+++ b/pkgs/development/python-modules/pygeos/default.nix
@@ -2,7 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , python
-, geos
+, geos311
 , pytestCheckHook
 , cython
 , numpy
@@ -18,7 +18,7 @@ buildPythonPackage rec {
   };
 
   nativeBuildInputs = [
-    geos # for geos-config
+    geos311 # for geos-config
     cython
   ];
 
