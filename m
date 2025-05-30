From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.coverage: 7.8.0 -> 7.8.2
Date: Fri, 30 May 2025 17:28:09 +0000
Message-ID: <412425.patch.04234a7c5db3@nixpkgs.nixlore.dev>
In-Reply-To: <412425@nixpkgs.nixlore.dev>
References: <412425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412425/commits/04234a7c5db3dceac785567ac63a24984cb75c89
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nedbat/coveragepy/compare/refs/tags/7.8.0...refs/tags/7.8.2

Changelog: https://github.com/nedbat/coveragepy/blob/7.8.2/CHANGES.rst
---
 pkgs/development/python-modules/coverage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index bca4d03d4a51..6139480d86f5 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "coverage";
-  version = "7.8.0";
+  version = "7.8.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nedbat";
     repo = "coveragepy";
     tag = version;
-    hash = "sha256-clnwx9Fa75aLfGe/MZVtIzE8Ah5EY7MQf8g11TSkl/c=";
+    hash = "sha256-PCMGxyG5zIc8iigi9BsuhyuyQindZnewqTgxErT/jHw=";
   };
 
   postPatch = ''
