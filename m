From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.starlette-context: 0.3.6 -> 0.4.0
Date: Tue, 04 Mar 2025 06:45:59 +0000
Message-ID: <386919.patch.fed773e0b72b@nixpkgs.nixlore.dev>
In-Reply-To: <386919@nixpkgs.nixlore.dev>
References: <386919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386919/commits/fed773e0b72be3e57f3fccbb68de693dd6888c22
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tomwojcik/starlette-context/releases/tag/v0.4.0
---
 pkgs/development/python-modules/starlette-context/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/starlette-context/default.nix b/pkgs/development/python-modules/starlette-context/default.nix
index 887761474238..434346951b5b 100644
--- a/pkgs/development/python-modules/starlette-context/default.nix
+++ b/pkgs/development/python-modules/starlette-context/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "starlette-context";
-  version = "0.3.6";
+  version = "0.4.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "tomwojcik";
     repo = "starlette-context";
     tag = "v${version}";
-    hash = "sha256-ZKwE2M86clYKdptd0o/j8VYUOj/Y/72uUnpxFbJ65vw=";
+    hash = "sha256-PzVZ458TdBLdbFJDN+X8hVU5zsRxcesihoDB+jRaKAg=";
   };
 
   build-system = [ poetry-core ];
