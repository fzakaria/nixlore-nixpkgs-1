From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python312Packages.presenterm-export: 0.2.6 -> 0.2.7
Date: Thu, 13 Feb 2025 22:06:34 +0000
Message-ID: <381874.patch.e1858153fc74@nixpkgs.nixlore.dev>
In-Reply-To: <381874@nixpkgs.nixlore.dev>
References: <381874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381874/commits/e1858153fc7417bc8045921cdce68761b62167c0
X-GitHub-Login: HeitorAugustoLN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/presenterm-export/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/presenterm-export/default.nix b/pkgs/development/python-modules/presenterm-export/default.nix
index 0e789e3c738d..b508f284d982 100644
--- a/pkgs/development/python-modules/presenterm-export/default.nix
+++ b/pkgs/development/python-modules/presenterm-export/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage rec {
   pname = "presenterm-export";
-  version = "0.2.6";
+  version = "0.2.7";
   pyproject = true;
 
   src = fetchPypi {
     pname = "presenterm_export";
     inherit version;
-    hash = "sha256-ZC/U0G3DEMoqzl/5mcKShOyOm1Zw6VQhP1txA7tlMR8=";
+    hash = "sha256-9TkZ52lA1l3PYs2DTgji0LDrG5kixnFffuMIfhILY1E=";
   };
 
   pythonRelaxDeps = true;
