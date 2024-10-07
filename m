From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dnspython: 2.6.1 -> 2.7.0
Date: Mon, 07 Oct 2024 18:07:50 +0000
Message-ID: <347143.patch.8b30d996bfbd@nixpkgs.nixlore.dev>
In-Reply-To: <347143@nixpkgs.nixlore.dev>
References: <347143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347143/commits/8b30d996bfbdae6f93ab1d250c818d2b2e9e8bf3
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 pkgs/development/python-modules/dnspython/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/dnspython/default.nix b/pkgs/development/python-modules/dnspython/default.nix
index d1d0d61398de..fa2a2565e916 100644
--- a/pkgs/development/python-modules/dnspython/default.nix
+++ b/pkgs/development/python-modules/dnspython/default.nix
@@ -21,14 +21,14 @@
 
 buildPythonPackage rec {
   pname = "dnspython";
-  version = "2.6.1";
+  version = "2.7.0";
   format = "pyproject";
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-6PD5wjp7fLmd7WTmw6bz5wHXj1DFXgArg53qciXP98w=";
+    hash = "sha256-zpxDLtoNyRz2GKXO3xpOFCZRGWu80sgOie1akH5c+vE=";
   };
 
   nativeBuildInputs = [ hatchling ];
