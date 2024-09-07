From: "kiran" <kiran@kryali.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.paramiko: 3.4.0 -> 3.4.1 https://github.com/paramiko/paramiko/blob/3.4.1/sites/www/changelog.rst
Date: Sat, 07 Sep 2024 15:19:07 +0000
Message-ID: <340322.patch.273de89dddf3@nixpkgs.nixlore.dev>
In-Reply-To: <340322@nixpkgs.nixlore.dev>
References: <340322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340322/commits/273de89dddf36a4a3e8063e59bbc86a1ca2305d9
X-GitHub-Login: kryali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/paramiko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
index 248dc1f51318..fffaa23ddd91 100644
--- a/pkgs/development/python-modules/paramiko/default.nix
+++ b/pkgs/development/python-modules/paramiko/default.nix
@@ -17,12 +17,12 @@
 
 buildPythonPackage rec {
   pname = "paramiko";
-  version = "3.4.0";
+  version = "3.4.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-qsCPJqMdxN/9koIVJ9FoLZnVL572hRloEUqHKPPCdNM=";
+    hash = "sha256-ixUwKHCvf2ZS8uA4l1wdKXPwYEbLXX1lNVZos+y+zgw=";
   };
 
   patches = [
