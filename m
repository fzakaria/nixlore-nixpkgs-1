From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.iterfzf: 1.4.0.54.3 -> 1.4.0.60.2
Date: Mon, 03 Mar 2025 08:19:14 +0000
Message-ID: <386638.patch.b455353e842c@nixpkgs.nixlore.dev>
In-Reply-To: <386638@nixpkgs.nixlore.dev>
References: <386638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386638/commits/b455353e842c1f7bc5726d6338175e3ed3386e4b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dahlia/iterfzf/compare/refs/tags/1.4.0.54.3...1.4.0.60.2

Changelog: https://github.com/dahlia/iterfzf/releases/tag/1.4.0.60.2
---
 pkgs/development/python-modules/iterfzf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iterfzf/default.nix b/pkgs/development/python-modules/iterfzf/default.nix
index 21176f203f9e..4d2a08c8e304 100644
--- a/pkgs/development/python-modules/iterfzf/default.nix
+++ b/pkgs/development/python-modules/iterfzf/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "iterfzf";
-  version = "1.4.0.54.3";
+  version = "1.4.0.60.2";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "dahlia";
     repo = "iterfzf";
     tag = version;
-    hash = "sha256-DvEFCHK+1TA/TTXG//hvXXbRclBkelonA3QsB4h7eRM=";
+    hash = "sha256-/9nEux//IaTFjiOqHBDXxURT/fyDS7ksdVPhsvUijpU=";
   };
 
   postPatch = ''
