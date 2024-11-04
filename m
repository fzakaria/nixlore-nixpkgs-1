From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.monzopy: 1.3.2 -> 1.4.2
Date: Mon, 04 Nov 2024 19:50:13 +0000
Message-ID: <353699.patch.525386d0eb4b@nixpkgs.nixlore.dev>
In-Reply-To: <353699@nixpkgs.nixlore.dev>
References: <353699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353699/commits/525386d0eb4bdca9157e914e64181e9dc0e25ef2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/JakeMartin-ICL/monzopy/compare/refs/tags/v1.3.2...v1.4.2

Changelog: https://github.com/JakeMartin-ICL/monzopy/releases/tag/v1.4.2
---
 pkgs/development/python-modules/monzopy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/monzopy/default.nix b/pkgs/development/python-modules/monzopy/default.nix
index 799f788d6f12..817a553581d4 100644
--- a/pkgs/development/python-modules/monzopy/default.nix
+++ b/pkgs/development/python-modules/monzopy/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "monzopy";
-  version = "1.3.2";
+  version = "1.4.2";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "JakeMartin-ICL";
     repo = "monzopy";
     rev = "refs/tags/v${version}";
-    hash = "sha256-9Gj0312NOumoIWN/ES+dgPL3IblgvBSCPZA97OKuhZQ=";
+    hash = "sha256-yO0mdqdoRdyl6BDT1vBuTh83zECck3atQtdtWhQCh9s=";
   };
 
   build-system = [ setuptools ];
