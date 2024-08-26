From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.iterfzf: 1.4.0.51.0 -> 1.4.0.54.3
Date: Mon, 26 Aug 2024 08:58:18 +0000
Message-ID: <337427.patch.45cf9835dc9a@nixpkgs.nixlore.dev>
In-Reply-To: <337427@nixpkgs.nixlore.dev>
References: <337427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337427/commits/45cf9835dc9ac6d5639b52629cf1197e07a8673e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dahlia/iterfzf/compare/refs/tags/1.4.0.51.0...1.4.0.54.3

Changelog: https://github.com/dahlia/iterfzf/releases/tag/1.4.0.54.3
---
 pkgs/development/python-modules/iterfzf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/iterfzf/default.nix b/pkgs/development/python-modules/iterfzf/default.nix
index 099fad45d53e..07710e18466b 100644
--- a/pkgs/development/python-modules/iterfzf/default.nix
+++ b/pkgs/development/python-modules/iterfzf/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "iterfzf";
-  version = "1.4.0.51.0";
+  version = "1.4.0.54.3";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "dahlia";
     repo = "iterfzf";
     rev = "refs/tags/${version}";
-    hash = "sha256-Xjk+r2PdIg+oULA5gfI129p1fNOO8RINNxP+pveiocM=";
+    hash = "sha256-DvEFCHK+1TA/TTXG//hvXXbRclBkelonA3QsB4h7eRM=";
   };
 
   postPatch = ''
