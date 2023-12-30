From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.awscrt: 0.19.19 -> 0.20.1
Date: Sat, 30 Dec 2023 22:18:34 +0000
Message-ID: <277800.patch.82b794e78730@nixpkgs.nixlore.dev>
In-Reply-To: <277800@nixpkgs.nixlore.dev>
References: <277800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277800/commits/82b794e78730af57a2ac0a69361bd362f8df64bd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/awslabs/aws-crt-python/releases/tag/v0.20.1
---
 pkgs/development/python-modules/awscrt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awscrt/default.nix b/pkgs/development/python-modules/awscrt/default.nix
index dc499f2bcb6c..ed3eb47c64d9 100644
--- a/pkgs/development/python-modules/awscrt/default.nix
+++ b/pkgs/development/python-modules/awscrt/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "awscrt";
-  version = "0.19.19";
+  version = "0.20.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-HBURU13uFGpsJqOC7T6tViWaEFs7fX2CNVOuVn0Djf4=";
+    hash = "sha256-q+IOGzAgqprkuKML5+0ZIiqkD5bOi0OE84oBM01+5fI=";
   };
 
   buildInputs = lib.optionals stdenv.isDarwin [
