From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dvc: 3.59.2 -> 3.60.0
Date: Fri, 06 Jun 2025 13:24:24 +0000
Message-ID: <414520.patch.972fb9f1e815@nixpkgs.nixlore.dev>
In-Reply-To: <414520@nixpkgs.nixlore.dev>
References: <414520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414520/commits/972fb9f1e81520e6bf2e764200fa099214d7aa85
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iterative/dvc/compare/refs/tags/3.59.2...refs/tags/3.60.0

Changelog: https://github.com/iterative/dvc/releases/tag/3.60.0
---
 pkgs/development/python-modules/dvc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dvc/default.nix b/pkgs/development/python-modules/dvc/default.nix
index b92a3cd973bd..4cb51d630c45 100644
--- a/pkgs/development/python-modules/dvc/default.nix
+++ b/pkgs/development/python-modules/dvc/default.nix
@@ -65,7 +65,7 @@
 
 buildPythonPackage rec {
   pname = "dvc";
-  version = "3.59.2";
+  version = "3.60.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -74,7 +74,7 @@ buildPythonPackage rec {
     owner = "iterative";
     repo = "dvc";
     tag = version;
-    hash = "sha256-MAnbQ6VXhUqtRJu40sINDPTmEUgXovEPvBuHYc4EiAQ=";
+    hash = "sha256-SFp7nhJfBi9VyodtnCGFaCUHo8zqpmL2JsO5D0cHjUg=";
   };
 
   pythonRelaxDeps = [
