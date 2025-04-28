From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.sse-starlette: 2.2.1 -> 2.3.3
Date: Mon, 28 Apr 2025 20:38:42 +0000
Message-ID: <402631.patch.0b5855f03faa@nixpkgs.nixlore.dev>
In-Reply-To: <402631@nixpkgs.nixlore.dev>
References: <402631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402631/commits/0b5855f03faa3ba4a2dda48dd4bb0cef7aba9feb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/sysid/sse-starlette/compare/refs/tags/v2.2.1...refs/tags/v2.3.3

Changelog: https://github.com/sysid/sse-starlette/blob/v2.3.3/CHANGELOG.md
---
 pkgs/development/python-modules/sse-starlette/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sse-starlette/default.nix b/pkgs/development/python-modules/sse-starlette/default.nix
index 9c3abbd7674d..2cea19d5da08 100644
--- a/pkgs/development/python-modules/sse-starlette/default.nix
+++ b/pkgs/development/python-modules/sse-starlette/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "sse-starlette";
-  version = "2.2.1";
+  version = "2.3.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "sysid";
     repo = "sse-starlette";
     tag = "v${version}";
-    hash = "sha256-gBwr4WHJXlh/G3qGbZUPD3pKeX1CI1iTlrI91MVmnJY=";
+    hash = "sha256-dflXjMOFBnQI794iK8o55oFxpuuBP+26suOZzqzLD/Q=";
   };
 
   build-system = [ setuptools ];
