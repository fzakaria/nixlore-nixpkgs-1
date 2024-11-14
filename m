From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pykoplenti: 1.2.2 -> 1.3.0
Date: Thu, 14 Nov 2024 05:19:41 +0000
Message-ID: <355823.patch.f6102cdf3d46@nixpkgs.nixlore.dev>
In-Reply-To: <355823@nixpkgs.nixlore.dev>
References: <355823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355823/commits/f6102cdf3d46f64f98fcc9929939b3f12befd89c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykoplenti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykoplenti/default.nix b/pkgs/development/python-modules/pykoplenti/default.nix
index cbca76c7467d..3325d730aa64 100644
--- a/pkgs/development/python-modules/pykoplenti/default.nix
+++ b/pkgs/development/python-modules/pykoplenti/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "pykoplenti";
-  version = "1.2.2";
+  version = "1.3.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "stegm";
     repo = "pykoplenti";
     rev = "refs/tags/v${version}";
-    hash = "sha256-2sGkHCIGo1lzLurvQBmq+16sodAaK8v+mAbIH/Gd3+E=";
+    hash = "sha256-6edlcjQvV+6q3/ytn9KR/IovduVREEQt8foE2lfsBko=";
   };
 
   pythonRelaxDeps = [ "pydantic" ];
