From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python312Packages.mypy-boto3-globalaccelerator: 1.37.0 -> 1.38.0
Date: Wed, 23 Apr 2025 07:24:59 +0000
Message-ID: <401049.patch.d1d2a5e7a2e3@nixpkgs.nixlore.dev>
In-Reply-To: <401049@nixpkgs.nixlore.dev>
References: <401049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401049/commits/d1d2a5e7a2e3add62f5c3252e58b6e4adf200a22
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 1aa178e59646..49a07287243d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -570,8 +570,8 @@ rec {
       "sha256-fFCo7FH66z7YG4f8O7Whl01/kGSZVZ0MS4FTIEmDpaM=";
 
   mypy-boto3-globalaccelerator =
-    buildMypyBoto3Package "globalaccelerator" "1.37.0"
-      "sha256-JSVZVCZ6P5A+EqjXHmbbDIdE1rKrdSwNcZvUbYxKpSA=";
+    buildMypyBoto3Package "globalaccelerator" "1.38.0"
+      "sha256-abALPaOoxM8dvwqd8j41mTT1Zmcn/sEVzlopSMc+fYM=";
 
   mypy-boto3-glue =
     buildMypyBoto3Package "glue" "1.37.31"
