From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python312Packages.yarl: 1.17.3 -> 1.18.3
Date: Tue, 03 Dec 2024 20:36:15 +0000
Message-ID: <361548.patch.534b9a983f43@nixpkgs.nixlore.dev>
In-Reply-To: <361548@nixpkgs.nixlore.dev>
References: <361548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361548/commits/534b9a983f43ac582fbb039047192aca5ae14ff8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aio-libs/yarl/blob/v1.18.3/CHANGES.rst
---
 pkgs/development/python-modules/yarl/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/yarl/default.nix b/pkgs/development/python-modules/yarl/default.nix
index c44b11693176..2bbc77852c8e 100644
--- a/pkgs/development/python-modules/yarl/default.nix
+++ b/pkgs/development/python-modules/yarl/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   cython,
   expandvars,
   setuptools,
@@ -18,17 +17,14 @@
 
 buildPythonPackage rec {
   pname = "yarl";
-  version = "1.17.1";
-
-  disabled = pythonOlder "3.8";
-
+  version = "1.18.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aio-libs";
     repo = "yarl";
     rev = "refs/tags/v${version}";
-    hash = "sha256-0/3hyx0n4UHlqZyGLGfdNlm04gCYiBjYYbaqRPoSfgA=";
+    hash = "sha256-j2z6YAFbQe26YUQGLBwLr9ztUoxMDJJGS9qYeVqSob0=";
   };
 
   build-system = [
