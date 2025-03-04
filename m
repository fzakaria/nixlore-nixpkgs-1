From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.chess: 1.11.1 -> 1.11.2
Date: Tue, 04 Mar 2025 09:54:42 +0000
Message-ID: <386971.patch.80ed34709975@nixpkgs.nixlore.dev>
In-Reply-To: <386971@nixpkgs.nixlore.dev>
References: <386971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386971/commits/80ed34709975357537c572c8063b45398776e2ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/chess/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/chess/default.nix b/pkgs/development/python-modules/chess/default.nix
index 87666e64d2bd..c5e4440f991a 100644
--- a/pkgs/development/python-modules/chess/default.nix
+++ b/pkgs/development/python-modules/chess/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "chess";
-  version = "1.11.1";
+  version = "1.11.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "niklasf";
     repo = "python-${pname}";
     tag = "v${version}";
-    hash = "sha256-OAYQ/XtM4AHfbpA+gVa/AjB3tyMtvgykpHc39WaU2CI=";
+    hash = "sha256-8LOp4HQI9UOdaj4/jwd79ftdnaO4HtzMVf1cwcYFCiA=";
   };
 
   build-system = [ setuptools ];
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Chess library with move generation, move validation, and support for common formats";
     homepage = "https://github.com/niklasf/python-chess";
-    changelog = "https://github.com/niklasf/python-chess/blob/v${version}/CHANGELOG.rst";
+    changelog = "https://github.com/niklasf/python-chess/blob/${src.tag}/CHANGELOG.rst";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ smancill ];
   };
