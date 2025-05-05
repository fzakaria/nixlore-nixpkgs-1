From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.vacuum-map-parser-base: 0.1.3 -> 0.1.5
Date: Mon, 05 May 2025 18:16:40 +0000
Message-ID: <404434.patch.59cbc0ef659d@nixpkgs.nixlore.dev>
In-Reply-To: <404434@nixpkgs.nixlore.dev>
References: <404434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404434/commits/59cbc0ef659d064ad30e872c9704ce1325ace204
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-base/compare/refs/tags/v0.1.3...refs/tags/v0.1.5

Changelog: https://github.com/PiotrMachowski/Python-package-vacuum-map-parser-base/releases/tag/v0.1.5
---
 .../python-modules/vacuum-map-parser-base/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vacuum-map-parser-base/default.nix b/pkgs/development/python-modules/vacuum-map-parser-base/default.nix
index 10b2af6260e8..1786d266bbdb 100644
--- a/pkgs/development/python-modules/vacuum-map-parser-base/default.nix
+++ b/pkgs/development/python-modules/vacuum-map-parser-base/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "vacuum-map-parser-base";
-  version = "0.1.3";
+  version = "0.1.5";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "PiotrMachowski";
     repo = "Python-package-${pname}";
     tag = "v${version}";
-    hash = "sha256-wX7RsJKSNZmi6uIDqsKxWe8VaYJPg4I3pwHHckMUOw4=";
+    hash = "sha256-jB3/m2qlaDnc9fVTlM0wR2ROZmJQ1h6a+awauOa312g=";
   };
 
   postPatch = ''
