From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.daqp: 0.6.0 -> 0.7.1
Date: Sat, 17 May 2025 12:18:12 +0000
Message-ID: <407915.patch.17dbc3c26181@nixpkgs.nixlore.dev>
In-Reply-To: <407915@nixpkgs.nixlore.dev>
References: <407915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407915/commits/17dbc3c2618170b792c7814a13c0065d76a8164d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/daqp/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/daqp/default.nix b/pkgs/development/python-modules/daqp/default.nix
index bfd149f40a0e..a68a54de281c 100644
--- a/pkgs/development/python-modules/daqp/default.nix
+++ b/pkgs/development/python-modules/daqp/default.nix
@@ -3,21 +3,21 @@
   fetchFromGitHub,
   buildPythonPackage,
   unittestCheckHook,
-  cython_0,
+  cython,
   setuptools,
   wheel,
   numpy,
 }:
 buildPythonPackage rec {
   pname = "daqp";
-  version = "0.6.0";
+  version = "0.7.1";
   format = "pyproject";
 
   src = fetchFromGitHub {
     owner = "darnstrom";
     repo = "daqp";
     tag = "v${version}";
-    hash = "sha256-9sPYyd8J78HKDxbwkogu8tW38rgYIctEWqrriqJKy0M=";
+    hash = "sha256-s22LVnK1qGjIpat21eXYF/Io49IYbWf1y+VUbYuPZaY=";
   };
 
   sourceRoot = "${src.name}/interfaces/daqp-python";
@@ -38,7 +38,7 @@ buildPythonPackage rec {
   ];
 
   nativeBuildInputs = [
-    cython_0
+    cython
     setuptools
     wheel
   ];
