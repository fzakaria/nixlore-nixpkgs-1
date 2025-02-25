From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "python313Packages.geoip2: 4.8.1 -> 5.0.1"
Date: Tue, 25 Feb 2025 23:33:13 +0000
Message-ID: <385121.patch.31474826bf6c@nixpkgs.nixlore.dev>
In-Reply-To: <385121@nixpkgs.nixlore.dev>
References: <385121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385121/commits/31474826bf6c5d9e85a196f968bf47971d5a5bfe
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 273183f0f8da36ac6dba3102ead77824f3ad92d6.

Causes too many commits for master.
---
 pkgs/development/python-modules/geoip2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/geoip2/default.nix b/pkgs/development/python-modules/geoip2/default.nix
index 605b7f67b1dc..a6b7b7081e2b 100644
--- a/pkgs/development/python-modules/geoip2/default.nix
+++ b/pkgs/development/python-modules/geoip2/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "geoip2";
-  version = "5.0.1";
+  version = "4.8.1";
   pyproject = true;
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-kK+LbTaH877yUfJwitAXsw1ifRFEwAQOq8TJAXqAfYY=";
+    hash = "sha256-muouq0s+YlL0dFZSiunDWxBMRSd2OcE/zhvofJL4Qlc=";
   };
 
   build-system = [
