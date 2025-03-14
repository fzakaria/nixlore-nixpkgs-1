From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.circuitbreaker: 2.0.0 -> 2.1.0
Date: Fri, 14 Mar 2025 19:28:28 +0000
Message-ID: <389910.patch.13d510ea228c@nixpkgs.nixlore.dev>
In-Reply-To: <389910@nixpkgs.nixlore.dev>
References: <389910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389910/commits/13d510ea228c16b12b02e9f86ef29c6ab3fb6b9c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fabfuel/circuitbreaker/compare/refs/tags/2.0.0...2.1.0
---
 pkgs/development/python-modules/circuitbreaker/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/circuitbreaker/default.nix b/pkgs/development/python-modules/circuitbreaker/default.nix
index 3210a741c85c..65f30b2d363c 100644
--- a/pkgs/development/python-modules/circuitbreaker/default.nix
+++ b/pkgs/development/python-modules/circuitbreaker/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "circuitbreaker";
-  version = "2.0.0";
+  version = "2.1.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "fabfuel";
     repo = pname;
     tag = version;
-    hash = "sha256-jaDCMGCZZu3STluYeHDNgdEPf2DNq7bXJ0LPV3JZdk0=";
+    hash = "sha256-lwLy/bWvXhmQbRJ6Qii7e0SrEL3iDPGs6k7Bqamvg50=";
   };
 
   nativeCheckInputs = [
