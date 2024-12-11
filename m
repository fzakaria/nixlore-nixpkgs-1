From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.rmscene: 0.6.0 -> 0.6.1
Date: Wed, 11 Dec 2024 23:30:59 +0000
Message-ID: <364388.patch.4c6c6453bb28@nixpkgs.nixlore.dev>
In-Reply-To: <364388@nixpkgs.nixlore.dev>
References: <364388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364388/commits/4c6c6453bb28785787d2ef1b16bc6df233bf4fd0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ricklupton/rmscene/compare/refs/tags/v0.6.0...v0.6.1

Changelog: https://github.com/ricklupton/rmscene/blob/refs/tags/v0.6.1/README.md#changelog
---
 pkgs/development/python-modules/rmscene/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rmscene/default.nix b/pkgs/development/python-modules/rmscene/default.nix
index f7c780f5238a..4a5bc6dee858 100644
--- a/pkgs/development/python-modules/rmscene/default.nix
+++ b/pkgs/development/python-modules/rmscene/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "rmscene";
-  version = "0.6.0";
+  version = "0.6.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "ricklupton";
     repo = "rmscene";
     rev = "refs/tags/v${version}";
-    hash = "sha256-BnTr3rLehP5uhzXWXKPaXcJCWW2ofk5N8amqoEUmlWo=";
+    hash = "sha256-mgEjGfoQW73DcwMEXflR3/Ole4c5uXZJVJ699KNSqKg=";
   };
 
   build-system = [
