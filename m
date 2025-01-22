From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.simple-term-menu: 1.6.4 -> 1.6.6
Date: Wed, 22 Jan 2025 11:44:12 +0000
Message-ID: <375797.patch.bed421e67dbe@nixpkgs.nixlore.dev>
In-Reply-To: <375797@nixpkgs.nixlore.dev>
References: <375797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375797/commits/bed421e67dbe7d30a6d0a7133d36759cfd6eaae8
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/IngoMeyer441/simple-term-menu/releases/tag/v1.6.6
---
 pkgs/development/python-modules/simple-term-menu/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simple-term-menu/default.nix b/pkgs/development/python-modules/simple-term-menu/default.nix
index ea67d21d5adc..b05bc234b335 100644
--- a/pkgs/development/python-modules/simple-term-menu/default.nix
+++ b/pkgs/development/python-modules/simple-term-menu/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "simple-term-menu";
-  version = "1.6.4";
+  version = "1.6.6";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-vpxdvY3xKkBLFM2Oldb8AtWMYOJVX2Xd3kF3fEh/s7k=";
+    hash = "sha256-mBPTb1dJ1i0gClWZseyIRpxxN4MSrcCEwAwAv7s4OJM=";
   };
 
   nativeBuildInputs = [ setuptools ];
