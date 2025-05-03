From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.onecache: 0.7.0 -> 0.7.1
Date: Sat, 03 May 2025 13:12:31 +0000
Message-ID: <403918.patch.34299bb09f88@nixpkgs.nixlore.dev>
In-Reply-To: <403918@nixpkgs.nixlore.dev>
References: <403918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403918/commits/34299bb09f88e1e092c5dad648ce5dce672b7cc6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sonic182/onecache/compare/refs/tags/0.7.0...refs/tags/0.7.1

Changelog: https://github.com/sonic182/onecache/blob/0.7.1/CHANGELOG.md
---
 pkgs/development/python-modules/onecache/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onecache/default.nix b/pkgs/development/python-modules/onecache/default.nix
index 3b1e0b7feb7e..d5baed55f2b3 100644
--- a/pkgs/development/python-modules/onecache/default.nix
+++ b/pkgs/development/python-modules/onecache/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "onecache";
-  version = "0.7.0";
+  version = "0.7.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "sonic182";
     repo = "onecache";
     tag = version;
-    hash = "sha256-go/3HntSLzzTmHS9CxGPHT6mwXl+6LuWFmkGygGIjqU=";
+    hash = "sha256-uUtH2MIsnAa3cC5W1NEecrSScpKsKLFrqz7f3WdAO70=";
   };
 
   build-system = [ poetry-core ];
