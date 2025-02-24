From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.bitstruct: 8.19.0 -> 8.20.0
Date: Mon, 24 Feb 2025 16:08:09 +0000
Message-ID: <384798.patch.391dccea0013@nixpkgs.nixlore.dev>
In-Reply-To: <384798@nixpkgs.nixlore.dev>
References: <384798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384798/commits/391dccea0013e9e93bc22e58a743b6beadcc0722
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bitstruct/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bitstruct/default.nix b/pkgs/development/python-modules/bitstruct/default.nix
index 7d64491e9733..61977300408f 100644
--- a/pkgs/development/python-modules/bitstruct/default.nix
+++ b/pkgs/development/python-modules/bitstruct/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "bitstruct";
-  version = "8.19.0";
+  version = "8.20.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-11up3e2FwX6IWiCaAOuOJI7kB2IUny8qeTYMqFdGfaw=";
+    hash = "sha256-9rFqkwlzE/KmwUZkDJPl+YijnDM2T4wgpChqwcXtXa4=";
   };
 
   pythonImportsCheck = [ "bitstruct" ];
