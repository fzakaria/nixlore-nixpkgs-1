From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pyjson5: 1.6.6 -> 1.6.7
Date: Thu, 17 Oct 2024 21:59:32 +0000
Message-ID: <349402.patch.655c7b0e425c@nixpkgs.nixlore.dev>
In-Reply-To: <349402@nixpkgs.nixlore.dev>
References: <349402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349402/commits/655c7b0e425c264a8699cbcf3e5c51d7bf2447d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kijewski/pyjson5/compare/refs/tags/v1.6.6...v1.6.7

Changelog: https://github.com/Kijewski/pyjson5/blob/1.6.7/CHANGELOG.md
---
 pkgs/development/python-modules/pyjson5/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyjson5/default.nix b/pkgs/development/python-modules/pyjson5/default.nix
index ea68a8ae8cf7..b1145f872496 100644
--- a/pkgs/development/python-modules/pyjson5/default.nix
+++ b/pkgs/development/python-modules/pyjson5/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "pyjson5";
-  version = "1.6.6";
+  version = "1.6.7";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "Kijewski";
     repo = "pyjson5";
     rev = "refs/tags/v${version}";
-    hash = "sha256-LNcz9JEOw6HO9eIf71w4NJdPOB4yixBfBeD7B/NLbfE=";
+    hash = "sha256-QggO1go9iQIy235I9CYOeC6JCoOT2sfDsrbSySN3mMw=";
     fetchSubmodules = true;
   };
 
