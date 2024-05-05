From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pydantic_1: 1.10.14 -> 1.10.15
Date: Sun, 05 May 2024 20:22:19 +0000
Message-ID: <309367.patch.ec9f16a43a7a@nixpkgs.nixlore.dev>
In-Reply-To: <309367@nixpkgs.nixlore.dev>
References: <309367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309367/commits/ec9f16a43a7a310f3a53ec392521923e193afa71
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pydantic/pydantic/blob/v1.10.15/HISTORY.md
---
 pkgs/development/python-modules/pydantic/1.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydantic/1.nix b/pkgs/development/python-modules/pydantic/1.nix
index 6078acc356ce..3b79b4ce9ee6 100644
--- a/pkgs/development/python-modules/pydantic/1.nix
+++ b/pkgs/development/python-modules/pydantic/1.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "pydantic";
-  version = "1.10.14";
+  version = "1.10.15";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "pydantic";
     repo = "pydantic";
     rev = "refs/tags/v${version}";
-    hash = "sha256-tcaHSPZggVwyzCgDmwOgcGqUmUrJOmkdSNudJTFQ3bc=";
+    hash = "sha256-RUd7VTkZT82zw5nVCbFndj5L3K75ulZEk/F70PVNhJI=";
   };
 
   nativeBuildInputs = [
