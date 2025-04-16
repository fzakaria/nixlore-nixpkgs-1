From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.py-tes: 1.1.0 -> 1.1.2
Date: Wed, 16 Apr 2025 08:26:11 +0000
Message-ID: <399127.patch.a435f15dc7d6@nixpkgs.nixlore.dev>
In-Reply-To: <399127@nixpkgs.nixlore.dev>
References: <399127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399127/commits/a435f15dc7d6eadc6ed8b22a142cad7dc7eb80ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ohsu-comp-bio/py-tes/compare/refs/tags/1.1.0...refs/tags/1.1.2

Changelog: https://github.com/ohsu-comp-bio/py-tes/releases/tag/1.1.2
---
 pkgs/development/python-modules/py-tes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-tes/default.nix b/pkgs/development/python-modules/py-tes/default.nix
index eaa25960948e..4429a8816794 100644
--- a/pkgs/development/python-modules/py-tes/default.nix
+++ b/pkgs/development/python-modules/py-tes/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "py-tes";
-  version = "1.1.0";
+  version = "1.1.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "ohsu-comp-bio";
     repo = "py-tes";
     tag = version;
-    hash = "sha256-PP6l9HITC8JDOUVwf+S5tDOZDIFST9Uz+ttG0xJwrB0=";
+    hash = "sha256-hZF4koc/nZ8rBYKfhIQCLtn4DKiljJrSBgkKX8bMoQ0=";
   };
 
   build-system = [ setuptools ];
