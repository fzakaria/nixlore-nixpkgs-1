From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/61] python313Packages.eq3btsmart: update dependencies
Date: Sun, 02 Mar 2025 20:03:41 +0000
Message-ID: <386461.patch.7b15a656293f@nixpkgs.nixlore.dev>
In-Reply-To: <386461@nixpkgs.nixlore.dev>
References: <386461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386461/commits/7b15a656293f85bac8e47e894dcffa8a537a96a9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/eq3btsmart/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/eq3btsmart/default.nix b/pkgs/development/python-modules/eq3btsmart/default.nix
index daba1c5a0322..bb1e3ec388fe 100644
--- a/pkgs/development/python-modules/eq3btsmart/default.nix
+++ b/pkgs/development/python-modules/eq3btsmart/default.nix
@@ -4,7 +4,6 @@
   fetchFromGitHub,
   setuptools,
   bleak,
-  construct,
   construct-typing,
   pytest-asyncio,
   pytestCheckHook,
@@ -26,7 +25,6 @@ buildPythonPackage rec {
 
   dependencies = [
     bleak
-    construct
     construct-typing
   ];
 
