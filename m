From: "Auguste \"laggron42\" Charpentier" <laggron42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] apply formatting
Date: Thu, 14 Mar 2024 19:42:06 +0000
Message-ID: <295960.patch.fc4305e00cff@nixpkgs.nixlore.dev>
In-Reply-To: <295960@nixpkgs.nixlore.dev>
References: <295960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295960/commits/fc4305e00cffaa7ea85730df1a45c6f137372cdf
X-GitHub-Login: laggron42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                     |  8 +++++---
 .../python-modules/aiohttp-json-rpc/default.nix     | 13 +++++++------
 2 files changed, 12 insertions(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index cebe9595dbd6..4eed989ff087 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12432,9 +12432,11 @@
     email = "laggron42@gmail.com";
     github = "laggron42";
     githubId = 23153234;
-    keys = [{
-      fingerprint = "550B 75F1 FFB8 CB5D 047F  52DA 03BE 32E5 2B95 C97F";
-    }];
+    keys = [
+      {
+        fingerprint = "550B 75F1 FFB8 CB5D 047F  52DA 03BE 32E5 2B95 C97F";
+      }
+    ];
   };
   lagoja = {
     github = "Lagoja";
diff --git a/pkgs/development/python-modules/aiohttp-json-rpc/default.nix b/pkgs/development/python-modules/aiohttp-json-rpc/default.nix
index e86a841f68f9..d2ae02dd2db4 100644
--- a/pkgs/development/python-modules/aiohttp-json-rpc/default.nix
+++ b/pkgs/development/python-modules/aiohttp-json-rpc/default.nix
@@ -1,9 +1,10 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, setuptools
-, wheel
-, aiohttp
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  wheel,
+  aiohttp,
 }:
 
 buildPythonPackage rec {
