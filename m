From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyarrow-hotfix: 0.6 -> 0.7
Date: Mon, 28 Apr 2025 20:38:11 +0000
Message-ID: <402628.patch.c091d5b671a9@nixpkgs.nixlore.dev>
In-Reply-To: <402628@nixpkgs.nixlore.dev>
References: <402628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402628/commits/c091d5b671a924ce34a4ab89acd3244d3eea0782
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pitrou/pyarrow-hotfix/compare/refs/tags/v0.6...refs/tags/v0.7

Changelog: https://github.com/pitrou/pyarrow-hotfix/releases/tag/v0.7
---
 pkgs/development/python-modules/pyarrow-hotfix/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyarrow-hotfix/default.nix b/pkgs/development/python-modules/pyarrow-hotfix/default.nix
index ae3b00fc1c05..f3d5083405bb 100644
--- a/pkgs/development/python-modules/pyarrow-hotfix/default.nix
+++ b/pkgs/development/python-modules/pyarrow-hotfix/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "pyarrow-hotfix";
-  version = "0.6";
+  version = "0.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "pitrou";
     repo = "pyarrow-hotfix";
     tag = "v${version}";
-    hash = "sha256-LlSbxIxvouzvlP6PB8J8fJaxWoRbxz4wTs7Gb5LbM4A=";
+    hash = "sha256-9K7rQUSd+at1WghTP8DlD44Op2VkvN1vlzF3ZLEIaRE=";
   };
 
   nativeBuildInputs = [ hatchling ];
