From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python312Packages.aiorun: 2024.5.1 -> 2024.8.1
Date: Tue, 31 Dec 2024 14:09:30 +0000
Message-ID: <369680.patch.24fc6ed5fb59@nixpkgs.nixlore.dev>
In-Reply-To: <369680@nixpkgs.nixlore.dev>
References: <369680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369680/commits/24fc6ed5fb597e49e0b9365c1e7b87a546ff0ac8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/cjrh/aiorun/blob/v2024.8.1/CHANGES
---
 pkgs/development/python-modules/aiorun/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiorun/default.nix b/pkgs/development/python-modules/aiorun/default.nix
index 53cfadb2118a..b088c6db2ccf 100644
--- a/pkgs/development/python-modules/aiorun/default.nix
+++ b/pkgs/development/python-modules/aiorun/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "aiorun";
-  version = "2024.5.1";
+  version = "2024.8.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "cjrh";
     repo = "aiorun";
     rev = "refs/tags/v${version}";
-    hash = "sha256-7wgsj44sX2Be/QyvG7KgQ/xSgsr+WPh7eeROeICSHGw=";
+    hash = "sha256-D+4IceCdPg1Akq1YgPuSGF7yAOhDe8PmioNBE5X7yuQ=";
   };
 
   build-system = [ flit-core ];
