From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.openai: 1.59.9 -> 1.61.1
Date: Mon, 27 Jan 2025 19:54:05 +0000
Message-ID: <377391.patch.a79982af609f@nixpkgs.nixlore.dev>
In-Reply-To: <377391@nixpkgs.nixlore.dev>
References: <377391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377391/commits/a79982af609fea2140fb7e310be59870240568ef
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openai/openai-python/compare/refs/tags/v1.59.9...1.61.1
---
 pkgs/development/python-modules/openai/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/openai/default.nix b/pkgs/development/python-modules/openai/default.nix
index 1514a6c7eefe..5b4e5410604c 100644
--- a/pkgs/development/python-modules/openai/default.nix
+++ b/pkgs/development/python-modules/openai/default.nix
@@ -32,12 +32,11 @@
   pytest-asyncio,
   pytest-mock,
   respx,
-
 }:
 
 buildPythonPackage rec {
   pname = "openai";
-  version = "1.59.9";
+  version = "1.61.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -46,7 +45,7 @@ buildPythonPackage rec {
     owner = "openai";
     repo = "openai-python";
     tag = "v${version}";
-    hash = "sha256-khdrpiurp/PigM5+0LJpXfSbG22e2I+2Jwsxo6MJKhQ=";
+    hash = "sha256-7dDsfEHHYJv6hbDPryhzZwCtdIzYUOABLOSXXQ1vau8=";
   };
 
   build-system = [
