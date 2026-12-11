From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.midea-local: 15.4.0 -> 15.5.0
Date: Fri, 11 Dec 2026 15:52:19 +0000
Message-ID: <600860.patch.6f454c846ee7@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/6f454c846ee7cb9e6f145216f65477b7e2e1c9ec
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/midea-lan/midea-local/compare/v15.4.0...v15.5.0

Changelog: https://github.com/midea-lan/midea-local/releases/tag/v15.5.0
---
 pkgs/development/python-modules/midea-local/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/midea-local/default.nix b/pkgs/development/python-modules/midea-local/default.nix
index b0c57f4b1b03..bf2d982eacf5 100644
--- a/pkgs/development/python-modules/midea-local/default.nix
+++ b/pkgs/development/python-modules/midea-local/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "midea-local";
-  version = "15.4.0";
+  version = "15.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "midea-lan";
     repo = "midea-local";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-7ztyoImYJBpmt17IuljjsNa+hunM0rDcJC8ESZrSinE=";
+    hash = "sha256-ywbCwvpSBd2+RoAYrgM1/9Aury5YgRRX+Wsgic9s+pI=";
   };
 
   postPatch = ''
@@ -49,7 +49,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
-    "pycryptodome"
+    "anyio"
     "platformdirs"
   ];
 
