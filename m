From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.libpass: 1.9.0 -> 1.9.1
Date: Mon, 12 May 2025 19:29:19 +0000
Message-ID: <406543.patch.33766103b9a8@nixpkgs.nixlore.dev>
In-Reply-To: <406543@nixpkgs.nixlore.dev>
References: <406543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406543/commits/33766103b9a8ee5ad050dca876f283efa40f76af
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ThirVondukr/passlib/compare/refs/tags/1.9.0...refs/tags/1.9.1

Changelog: https://github.com/ThirVondukr/passlib/blob/1.9.1/CHANGELOG.md
---
 pkgs/development/python-modules/libpass/default.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/libpass/default.nix b/pkgs/development/python-modules/libpass/default.nix
index 552635219bd7..3b3ad366d7c6 100644
--- a/pkgs/development/python-modules/libpass/default.nix
+++ b/pkgs/development/python-modules/libpass/default.nix
@@ -14,22 +14,18 @@
 
 buildPythonPackage rec {
   pname = "libpass";
-  version = "1.9.0";
+  version = "1.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ThirVondukr";
     repo = "passlib";
     tag = version;
-    hash = "sha256-Q5OEQkty0/DugRvF5LA+PaDDlF/6ysx4Nel5K2kH5s4=";
+    hash = "sha256-G6Fu1RjVb+OPdxt2hWpgAzTefRA41S0zV4hSvvCEWEA=";
   };
 
   build-system = [ hatchling ];
 
-  dependencies = [
-    typing-extensions
-  ];
-
   optional-dependencies = {
     argon2 = [ argon2-cffi ];
     bcrypt = [ bcrypt ];
