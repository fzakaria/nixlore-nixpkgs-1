From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python312Packages.mypy-boto3-es: 1.36.0 -> 1.37.0
Date: Wed, 26 Feb 2025 16:35:10 +0000
Message-ID: <385292.patch.c528b2728c9f@nixpkgs.nixlore.dev>
In-Reply-To: <385292@nixpkgs.nixlore.dev>
References: <385292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385292/commits/c528b2728c9f450ae2e2ccc21d4ce8d70157ee41
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 910d0ff235c8..5e62e2b3abb3 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -514,8 +514,8 @@ rec {
       "sha256-JWoUicPKfYEWcJV9Jc/DqxTwWMskVLbzxPwuL6W69zw=";
 
   mypy-boto3-es =
-    buildMypyBoto3Package "es" "1.36.0"
-      "sha256-6spN2EnD4ZLu0app85PgOVuSu0vFyPOeAootshpBDTM=";
+    buildMypyBoto3Package "es" "1.37.0"
+      "sha256-jKo/VYOtHEWPFh3w0Q3rg3nlreizEcNG7C/eADRNy88=";
 
   mypy-boto3-events =
     buildMypyBoto3Package "events" "1.36.0"
