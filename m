From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pykeepass: 4.1.0.post1 -> 4.1.1.post1
Date: Sun, 09 Mar 2025 01:36:12 +0000
Message-ID: <388341.patch.83e542d44a45@nixpkgs.nixlore.dev>
In-Reply-To: <388341@nixpkgs.nixlore.dev>
References: <388341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388341/commits/83e542d44a451fd7ee1b99c5cc6b1b33e6165d7f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libkeepass/pykeepass/compare/refs/tags/v4.1.0.post1...v4.1.1.post1

Changelog: https://github.com/libkeepass/pykeepass/blob/refs/tags/v4.1.1.post1/CHANGELOG.rst
---
 pkgs/development/python-modules/pykeepass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
index 7b287f1ef22b..90eef8f57267 100644
--- a/pkgs/development/python-modules/pykeepass/default.nix
+++ b/pkgs/development/python-modules/pykeepass/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pykeepass";
-  version = "4.1.0.post1";
+  version = "4.1.1.post1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "libkeepass";
     repo = "pykeepass";
     tag = "v${version}";
-    hash = "sha256-64is/XoRF/kojqd4jQIAQi1od8TRhiv9uR+WNIGvP2A=";
+    hash = "sha256-DeEz3zrUK3cXIvMK/32Zn3FPiNsenhpAb17Zgel826s=";
   };
 
   build-system = [ setuptools ];
