From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.linkify-it-py: 2.0.2 -> 2.0.3
Date: Wed, 20 Mar 2024 06:00:55 +0000
Message-ID: <297385.patch.1f8ee1b6e2f8@nixpkgs.nixlore.dev>
In-Reply-To: <297385@nixpkgs.nixlore.dev>
References: <297385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297385/commits/1f8ee1b6e2f84caf90ad856e3408927d540c41ca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/tsutsu3/linkify-it-py/compare/refs/tags/v2.0.2...v2.0.3

Changelog: https://github.com/tsutsu3/linkify-it-py/blob/v2.0.3/CHANGELOG.md
---
 pkgs/development/python-modules/linkify-it-py/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/linkify-it-py/default.nix b/pkgs/development/python-modules/linkify-it-py/default.nix
index a1bf7547bc6d..cdfacf8f2197 100644
--- a/pkgs/development/python-modules/linkify-it-py/default.nix
+++ b/pkgs/development/python-modules/linkify-it-py/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "linkify-it-py";
-  version = "2.0.2";
+  version = "2.0.3";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "tsutsu3";
     repo = "linkify-it-py";
     rev = "refs/tags/v${version}";
-    hash = "sha256-e3k2RblqvzWSSIrJL6ib2dxFw7T5vXlN8DrCV1qEr6w=";
+    hash = "sha256-BLwIityUZDVdSbvTpLf6QUlZUavWzG/45Nfffn18/vU=";
   };
 
   nativeBuildInputs = [
