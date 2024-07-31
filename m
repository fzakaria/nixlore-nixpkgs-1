From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pykeepass: 4.1.0-post1 -> 4.1.0.post1
Date: Wed, 31 Jul 2024 14:37:02 +0000
Message-ID: <331310.patch.9926c3152975@nixpkgs.nixlore.dev>
In-Reply-To: <331310@nixpkgs.nixlore.dev>
References: <331310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331310/commits/9926c31529759968eb1dcfe27d8a0f99d4a60030
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/libkeepass/pykeepass/compare/refs/tags/v4.1.0-post1...v4.1.0.post1

Changelog: https://github.com/libkeepass/pykeepass/blob/refs/tags/v4.1.0.post1/CHANGELOG.rst
---
 pkgs/development/python-modules/pykeepass/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykeepass/default.nix b/pkgs/development/python-modules/pykeepass/default.nix
index 5e084b0e3316..b6bac1517114 100644
--- a/pkgs/development/python-modules/pykeepass/default.nix
+++ b/pkgs/development/python-modules/pykeepass/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pykeepass";
-  version = "4.1.0-post1";
+  version = "4.1.0.post1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "libkeepass";
     repo = "pykeepass";
     rev = "refs/tags/v${version}";
-    hash = "sha256-CsVwjv+9v+yzjywq9bppma+kkrlsXlvU8TsKmq466II=";
+    hash = "sha256-64is/XoRF/kojqd4jQIAQi1od8TRhiv9uR+WNIGvP2A=";
   };
 
   build-system = [ setuptools ];
