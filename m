From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.watchdog-gevent: format with nixfmt
Date: Mon, 29 Apr 2024 09:51:26 +0000
Message-ID: <307714.patch.ef3f03f77a27@nixpkgs.nixlore.dev>
In-Reply-To: <307714@nixpkgs.nixlore.dev>
References: <307714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307714/commits/ef3f03f77a2715e7db16d9a79093aeb07c7c91bd
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../watchdog-gevent/default.nix               | 22 +++++++++++--------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/watchdog-gevent/default.nix b/pkgs/development/python-modules/watchdog-gevent/default.nix
index c892c670431a..2db64a84999c 100644
--- a/pkgs/development/python-modules/watchdog-gevent/default.nix
+++ b/pkgs/development/python-modules/watchdog-gevent/default.nix
@@ -1,11 +1,12 @@
-{ lib
-, buildPythonPackage
-, fetchFromGitHub
-, gevent
-, pytestCheckHook
-, setuptools
-, pythonOlder
-, watchdog
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  gevent,
+  pytestCheckHook,
+  setuptools,
+  pythonOlder,
+  watchdog,
 }:
 
 buildPythonPackage rec {
@@ -30,7 +31,10 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
-  dependencies = [ gevent watchdog ];
+  dependencies = [
+    gevent
+    watchdog
+  ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
