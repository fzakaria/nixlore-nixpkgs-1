From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python311Packages.slowapi: 0.1.8 -> 0.1.9
Date: Sun, 11 Feb 2024 08:23:53 +0000
Message-ID: <287965.patch.282d32e76a4c@nixpkgs.nixlore.dev>
In-Reply-To: <287965@nixpkgs.nixlore.dev>
References: <287965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287965/commits/282d32e76a4c2538cbedf332ce99fcac82b2b647
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/laurentS/slowapi/compare/refs/tags/v0.1.8...v0.1.9

Changelog: https://github.com/laurentS/slowapi/blob/v0.1.9/CHANGELOG.md
---
 pkgs/development/python-modules/slowapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slowapi/default.nix b/pkgs/development/python-modules/slowapi/default.nix
index 089d4d2743e9..a188f6b9c7bd 100644
--- a/pkgs/development/python-modules/slowapi/default.nix
+++ b/pkgs/development/python-modules/slowapi/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "slowapi";
-  version = "0.1.8";
+  version = "0.1.9";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "laurentS";
     repo = pname;
     rev = "refs/tags/v${version}";
-    hash = "sha256-xgHz8b95SXf/GwzKPfQ/RHbUNJfCx6+7a2HB8+6hjsw=";
+    hash = "sha256-R/Mr+Qv22AN7HCDGmAUVh4efU8z4gMIyhC0AuKmxgdE=";
   };
 
   pythonRelaxDeps = [
