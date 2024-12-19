From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pypalazzetti: 0.1.14 -> 0.1.15
Date: Thu, 19 Dec 2024 23:16:02 +0000
Message-ID: <366669.patch.fc0ccd99304f@nixpkgs.nixlore.dev>
In-Reply-To: <366669@nixpkgs.nixlore.dev>
References: <366669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366669/commits/fc0ccd99304f3f473056d9fcf2d7468f5e26b18e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dotvav/py-palazzetti-api/compare/refs/tags/v0.1.14...v0.1.15

Changelog: https://github.com/dotvav/py-palazzetti-api/blob/refs/tags/v0.1.15/CHANGELOG.md
---
 pkgs/development/python-modules/pypalazzetti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypalazzetti/default.nix b/pkgs/development/python-modules/pypalazzetti/default.nix
index 5c92889982e8..5c022324c187 100644
--- a/pkgs/development/python-modules/pypalazzetti/default.nix
+++ b/pkgs/development/python-modules/pypalazzetti/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "pypalazzetti";
-  version = "0.1.14";
+  version = "0.1.15";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "dotvav";
     repo = "py-palazzetti-api";
     rev = "refs/tags/v${version}";
-    hash = "sha256-TDD3/UghNtsSAWV0k1I4MOjTFZB+sBqGgpKwy1p9Gx4=";
+    hash = "sha256-gqJZVlX060BMbTbkbpK6UMnM71Mr06sNHX++ObI3Y5Y=";
   };
 
   build-system = [ setuptools ];
