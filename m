From: "Auguste \"laggron42\" Charpentier" <laggron42@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] apply formatting
Date: Fri, 15 Mar 2024 15:31:46 +0000
Message-ID: <296176.patch.f3b2d7b3b76b@nixpkgs.nixlore.dev>
In-Reply-To: <296176@nixpkgs.nixlore.dev>
References: <296176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296176/commits/f3b2d7b3b76b1dc84580f29cf0eae079d36e211a
X-GitHub-Login: laggron42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                   |  8 +++++---
 .../python-modules/red-commons/default.nix        | 15 ++++++++-------
 2 files changed, 13 insertions(+), 10 deletions(-)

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
diff --git a/pkgs/development/python-modules/red-commons/default.nix b/pkgs/development/python-modules/red-commons/default.nix
index 80015a37a371..7bbfd076e755 100644
--- a/pkgs/development/python-modules/red-commons/default.nix
+++ b/pkgs/development/python-modules/red-commons/default.nix
@@ -1,10 +1,11 @@
-{ lib
-, buildPythonPackage
-, fetchPypi
-, flit-core
-, black
-, flake8
-, isort
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  flit-core,
+  black,
+  flake8,
+  isort,
 }:
 
 buildPythonPackage rec {
