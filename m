From: =?utf-8?q?Marcel_M=C3=BCller?= <neikos@neikos.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] bikeshed: 5.1.2 -> 5.2.0
Date: Fri, 04 Jul 2025 11:52:27 +0000
Message-ID: <422394.patch.573040ed9c88@nixpkgs.nixlore.dev>
In-Reply-To: <422394@nixpkgs.nixlore.dev>
References: <422394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422394/commits/573040ed9c88ea1322e38d9627ca0fddbc8b2d5c
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcel Müller <neikos@neikos.email>
(cherry picked from commit 668cd63c855b2843c98e5ad0336aa9f98326d53e)
---
 pkgs/applications/misc/bikeshed/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/bikeshed/default.nix b/pkgs/applications/misc/bikeshed/default.nix
index 9514ee112bdf..f73b02f01968 100644
--- a/pkgs/applications/misc/bikeshed/default.nix
+++ b/pkgs/applications/misc/bikeshed/default.nix
@@ -10,6 +10,7 @@
   alive-progress,
   async-timeout,
   attrs,
+  cddlparser,
   certifi,
   charset-normalizer,
   cssselect,
@@ -38,12 +39,12 @@
 
 buildPythonApplication rec {
   pname = "bikeshed";
-  version = "5.1.2";
+  version = "5.2.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-QIADVcxgJreH2pvXRVIBE5p6nEEYZtTiSo00RrpFT+E=";
+    hash = "sha256-HUPkLEpwLRnrffUMN62WPqsZX2UsGqPfjEa91UMbUMM=";
   };
 
   build-system = [ setuptools ];
@@ -58,6 +59,7 @@ buildPythonApplication rec {
     alive-progress
     async-timeout
     attrs
+    cddlparser
     certifi
     charset-normalizer
     cssselect
