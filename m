From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.atomman: 1.4.11 -> 1.5.0
Date: Thu, 29 May 2025 12:26:31 +0000
Message-ID: <412067.patch.c9b3c4f0d1d7@nixpkgs.nixlore.dev>
In-Reply-To: <412067@nixpkgs.nixlore.dev>
References: <412067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412067/commits/c9b3c4f0d1d70345fb8ead45b6fa14af9c9258d1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/usnistgov/atomman/compare/refs/tags/v1.4.11...refs/tags/v1.5.0

Changelog: https://github.com/usnistgov/atomman/blob/refs/tags/v1.5.0/UPDATES.rst
---
 pkgs/development/python-modules/atomman/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/atomman/default.nix b/pkgs/development/python-modules/atomman/default.nix
index e53f91efaa99..58da8ec41364 100644
--- a/pkgs/development/python-modules/atomman/default.nix
+++ b/pkgs/development/python-modules/atomman/default.nix
@@ -21,7 +21,7 @@
 
 buildPythonPackage rec {
   pname = "atomman";
-  version = "1.4.11";
+  version = "1.5.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -30,7 +30,7 @@ buildPythonPackage rec {
     owner = "usnistgov";
     repo = "atomman";
     tag = "v${version}";
-    hash = "sha256-2yxHv9fSgLM5BeUkXV9NX+xyplXtyfWodwS9sVUVzqU=";
+    hash = "sha256-NFv811grKNZcC5RrC371k0kK/pPYLg3V0cnr+gX7Cnw=";
   };
 
   build-system = [
