From: =?utf-8?q?Carl_Thom=C3=A9?= <carlthome@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] casbin -> pycasbin
Date: Tue, 15 Jul 2025 14:18:46 +0000
Message-ID: <425446.patch.d8c59295c2fc@nixpkgs.nixlore.dev>
In-Reply-To: <425446@nixpkgs.nixlore.dev>
References: <425446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425446/commits/d8c59295c2fc2f78d9625a0603ff2bb9dc44e8c8
X-GitHub-Login: carlthome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skypilot/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/skypilot/package.nix b/pkgs/by-name/sk/skypilot/package.nix
index 1b9710417630..b0e93580c7d1 100644
--- a/pkgs/by-name/sk/skypilot/package.nix
+++ b/pkgs/by-name/sk/skypilot/package.nix
@@ -23,7 +23,7 @@ python3Packages.buildPythonApplication rec {
   dependencies = with python3Packages; [
     aiofiles
     cachetools
-    casbin
+    pycasbin
     click
     colorama
     cryptography
@@ -70,7 +70,7 @@ python3Packages.buildPythonApplication rec {
       azure-storage-blob
       boto3
       botocore
-      casbin
+      pycasbin
       colorama
       cudo-compute
       docker
@@ -169,7 +169,7 @@ python3Packages.buildPythonApplication rec {
       ray
     ];
     server = [
-      casbin
+      pycasbin
       passlib
       pyjwt
       sqlalchemy-adapter
