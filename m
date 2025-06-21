From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.signxml: 4.0.2 -> 4.0.3
Date: Sat, 21 Jun 2025 13:53:11 +0000
Message-ID: <418760.patch.7d4eb804a93f@nixpkgs.nixlore.dev>
In-Reply-To: <418760@nixpkgs.nixlore.dev>
References: <418760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418760/commits/7d4eb804a93f4db132d5085d0de56158ce841efd
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/XML-Security/signxml/compare/refs/tags/v4.0.2...v4.0.3

Changelog: https://github.com/XML-Security/signxml/blob/refs/tags/v4.0.3/Changes.rst
(cherry picked from commit 16135549ea0f04e25afd368ad1c9f9949e135916)
---
 pkgs/development/python-modules/signxml/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/signxml/default.nix b/pkgs/development/python-modules/signxml/default.nix
index 2377614a76e3..d848c9b77581 100644
--- a/pkgs/development/python-modules/signxml/default.nix
+++ b/pkgs/development/python-modules/signxml/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "signxml";
-  version = "4.0.2";
+  version = "4.0.3";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "XML-Security";
     repo = "signxml";
     tag = "v${version}";
-    hash = "sha256-ZpboU0N8dD03yHSboMpC+TJvp16StM45Qhn0Hv9+6fg=";
+    hash = "sha256-TZqYNYVzGEhftP/RXiBtThK38AOPLi2DRAwnFh2Za5U=";
   };
 
   build-system = [ setuptools ];
