From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pyprosegur: 0.0.11 -> 0.0.12
Date: Fri, 06 Sep 2024 18:20:34 +0000
Message-ID: <340158.patch.eeef90aef29f@nixpkgs.nixlore.dev>
In-Reply-To: <340158@nixpkgs.nixlore.dev>
References: <340158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340158/commits/eeef90aef29f365ad4b505d7a4bb184011980880
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dgomes/pyprosegur/compare/refs/tags/0.0.11...0.0.12

Changelog: https://github.com/dgomes/pyprosegur/releases/tag/0.0.12
---
 pkgs/development/python-modules/pyprosegur/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyprosegur/default.nix b/pkgs/development/python-modules/pyprosegur/default.nix
index ff835d023496..e1bf7d6eb432 100644
--- a/pkgs/development/python-modules/pyprosegur/default.nix
+++ b/pkgs/development/python-modules/pyprosegur/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "pyprosegur";
-  version = "0.0.11";
+  version = "0.0.12";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "dgomes";
     repo = "pyprosegur";
     rev = "refs/tags/${version}";
-    hash = "sha256-DBr/MtomB7MlZlK8YBvtY1MIstLxotOkv07zZNNuRtM=";
+    hash = "sha256-A223aafa0eXNBVd2cVVV7p2wXg4Z2rcoggM3czmRsOE=";
   };
 
   nativeBuildInputs = [ setuptools ];
