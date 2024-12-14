From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aiosignal: 1.3.1 -> 1.3.2
Date: Sat, 14 Dec 2024 15:21:11 +0000
Message-ID: <365204.patch.7a2f1169c16d@nixpkgs.nixlore.dev>
In-Reply-To: <365204@nixpkgs.nixlore.dev>
References: <365204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365204/commits/7a2f1169c16d5f50c6ecd4cecc976e0505f5a4ee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiosignal/compare/v1.3.1...v1.3.2

Changelog: https://github.com/aio-libs/aiosignal/blob/v1.3.2/CHANGES.rst
---
 pkgs/development/python-modules/aiosignal/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosignal/default.nix b/pkgs/development/python-modules/aiosignal/default.nix
index 7e024ce27626..cf74cfca0fb1 100644
--- a/pkgs/development/python-modules/aiosignal/default.nix
+++ b/pkgs/development/python-modules/aiosignal/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "aiosignal";
-  version = "1.3.1";
+  version = "1.3.2";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "aio-libs";
     repo = pname;
     rev = "v${version}";
-    hash = "sha256-vx3Fe28r+0it1UFwyDSD9NNyeIN4tywTyr4pVp49WuU=";
+    hash = "sha256-CvNarJpSq8EKnt+PuSerMK/ZVbxL9rp7rQ4dkWykG1M=";
   };
 
   propagatedBuildInputs = [ frozenlist ];
