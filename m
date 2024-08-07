From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cython: 3.0.10 -> 3.0.11
Date: Wed, 07 Aug 2024 20:25:58 +0000
Message-ID: <333075.patch.1a03e743f4bc@nixpkgs.nixlore.dev>
In-Reply-To: <333075@nixpkgs.nixlore.dev>
References: <333075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333075/commits/1a03e743f4bcb9f7f9d84f2ba1b2e8b894b7082d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/cython/cython/blob/3.0.11/CHANGES.rst
---
 pkgs/development/python-modules/cython/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/cython/default.nix b/pkgs/development/python-modules/cython/default.nix
index 1efad920d344..2d3333ecec6a 100644
--- a/pkgs/development/python-modules/cython/default.nix
+++ b/pkgs/development/python-modules/cython/default.nix
@@ -34,13 +34,13 @@ let
 in
 buildPythonPackage rec {
   pname = "cython";
-  version = "3.0.10";
+  version = "3.0.11";
   pyproject = true;
 
   src = fetchPypi {
-    pname = "Cython";
+    pname = "cython";
     inherit version;
-    hash = "sha256-3MlnOTMfuFTc9QP5RgdXbP6EiAZsYcpQ39VYNvEy3pk=";
+    hash = "sha256-cUbdKvhoK0ymEzGFHmrrzp/lFY51MAND+AwHyoCx+v8=";
   };
 
   build-system = [
