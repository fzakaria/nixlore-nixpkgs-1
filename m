From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python312Packages.mypy-boto3-s3control: 1.37.12 -> 1.37.24
Date: Tue, 01 Apr 2025 07:04:26 +0000
Message-ID: <395089.patch.92454fc02d95@nixpkgs.nixlore.dev>
In-Reply-To: <395089@nixpkgs.nixlore.dev>
References: <395089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395089/commits/92454fc02d95ced9a8246b889b593209bb89e4e2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d9e624cbca4c..bf5571f38aaa 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1166,8 +1166,8 @@ rec {
       "sha256-TfCXUlYTKrRSiWudNlcYZqgWFX1RnPEsZheVspBuLpw=";
 
   mypy-boto3-s3control =
-    buildMypyBoto3Package "s3control" "1.37.12"
-      "sha256-oMRwStfBJ8LF46LSWi6SEfd+VzEPExU7Wrku/a8+Ej4=";
+    buildMypyBoto3Package "s3control" "1.37.24"
+      "sha256-N3NhxNIrQwWigp98j/5vZqnBZdlJhtiIeHlEjfLvLjc=";
 
   mypy-boto3-s3outposts =
     buildMypyBoto3Package "s3outposts" "1.37.0"
