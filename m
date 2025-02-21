From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python312Packages.mypy-boto3-textract: 1.36.0 -> 1.37.0
Date: Fri, 21 Feb 2025 02:54:11 +0000
Message-ID: <383826.patch.6445df049a01@nixpkgs.nixlore.dev>
In-Reply-To: <383826@nixpkgs.nixlore.dev>
References: <383826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383826/commits/6445df049a01d5105af4057ae5d626c9a8b69591
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 607f55c3f732..d47060cf54e7 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1350,8 +1350,8 @@ rec {
       "sha256-Q6jp3mno2bHBHEDvPBrJwgBpEm+ImlFJHIBvKyP+b38=";
 
   mypy-boto3-textract =
-    buildMypyBoto3Package "textract" "1.36.0"
-      "sha256-FW/moXZl11tEMK6bMU2c11Mwo8xMfgP3LemSM8G1VMU=";
+    buildMypyBoto3Package "textract" "1.37.0"
+      "sha256-i1CDDf10g0E5aU1j0fTuBLtdSnlCZ+bijDIjv5sw6Jc=";
 
   mypy-boto3-timestream-query =
     buildMypyBoto3Package "timestream-query" "1.36.0"
