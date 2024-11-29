From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.whenever: 0.6.13 -> 0.6.14
Date: Fri, 29 Nov 2024 10:41:27 +0000
Message-ID: <360102.patch.c08859b27a4e@nixpkgs.nixlore.dev>
In-Reply-To: <360102@nixpkgs.nixlore.dev>
References: <360102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360102/commits/c08859b27a4e65c4fd8d121dd3a3692902b396e2
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ariebovenberg/whenever/blob/refs/tags/0.6.14/CHANGELOG.rst
---
 pkgs/development/python-modules/whenever/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whenever/default.nix b/pkgs/development/python-modules/whenever/default.nix
index 50a6411d021d..4beb8ecee43e 100644
--- a/pkgs/development/python-modules/whenever/default.nix
+++ b/pkgs/development/python-modules/whenever/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage rec {
   pname = "whenever";
-  version = "0.6.13";
+  version = "0.6.14";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -29,7 +29,7 @@ buildPythonPackage rec {
     owner = "ariebovenberg";
     repo = "whenever";
     rev = "refs/tags/${version}";
-    hash = "sha256-JappuvryhFyVUqfgb+4Nk2ULCi3QY7x9p4FqV78qkqI=";
+    hash = "sha256-y1Cb9oUVFZfs9o0ciE2g3aOql2CFzPCzXXxW4j5IK6Q=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
