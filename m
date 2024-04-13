From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] python312Packages.mypy-boto3-machinelearning: 1.34.0 -> 1.35.0
Date: Sat, 13 Apr 2024 18:29:48 +0000
Message-ID: <303877.patch.53dade949fa5@nixpkgs.nixlore.dev>
In-Reply-To: <303877@nixpkgs.nixlore.dev>
References: <303877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303877/commits/53dade949fa52621dab20a4535d96f4fe4f57acc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e75f054bb9d0..f8cb2323b841 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -847,8 +847,8 @@ rec {
       "sha256-rn9xCU8qtkR/zRzi5MM9dNInJOa30VrYRj2hBLN9Zao=";
 
   mypy-boto3-machinelearning =
-    buildMypyBoto3Package "machinelearning" "1.34.0"
-      "sha256-DeiBu3PQMageEUlVdjH/1uELsPwo4IVhYzDlJFBohKg=";
+    buildMypyBoto3Package "machinelearning" "1.35.0"
+      "sha256-TNj5R4DxrKdlOa5u7O9gNwkzMkLPP1mcxYyu3bbONgY=";
 
   mypy-boto3-macie =
     buildMypyBoto3Package "macie" "1.29.0"
