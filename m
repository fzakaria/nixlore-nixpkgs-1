From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.powerapi: 2.9.1 -> 2.10.0
Date: Sat, 29 Mar 2025 09:11:43 +0000
Message-ID: <394235.patch.2b83067d3b4b@nixpkgs.nixlore.dev>
In-Reply-To: <394235@nixpkgs.nixlore.dev>
References: <394235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394235/commits/2b83067d3b4b9abd02f616bb97dc1739bfdefd80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/powerapi-ng/powerapi/compare/refs/tags/v2.9.1...v2.10.0

Changelog: https://github.com/powerapi-ng/powerapi/releases/tag/v2.10.0
---
 pkgs/development/python-modules/powerapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/powerapi/default.nix b/pkgs/development/python-modules/powerapi/default.nix
index 69aa219c68ae..1ae18ae1e5cd 100644
--- a/pkgs/development/python-modules/powerapi/default.nix
+++ b/pkgs/development/python-modules/powerapi/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "powerapi";
-  version = "2.9.1";
+  version = "2.10.0";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "powerapi-ng";
     repo = "powerapi";
     tag = "v${version}";
-    hash = "sha256-iFWCrO9frMK68kefmKQrXra1g5efDCj2ZOlVwxDNvXw=";
+    hash = "sha256-rn1qe0RwYuUR23CgzOOeiwe1wuFihnhQ9a6ALgSP/cQ=";
   };
 
   build-system = [ setuptools ];
