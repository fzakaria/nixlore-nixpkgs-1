From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python312Packages.mypy-boto3-efs: 1.36.0 -> 1.37.0
Date: Wed, 26 Feb 2025 16:34:59 +0000
Message-ID: <385292.patch.65418851b095@nixpkgs.nixlore.dev>
In-Reply-To: <385292@nixpkgs.nixlore.dev>
References: <385292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385292/commits/65418851b095de6220d165496f3a2fd5d397b57d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index fba948b45776..4941d49884b6 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -466,8 +466,8 @@ rec {
       "sha256-bL23Spt21iUGPYuDKphfHHaMMeGxbsrieowsWA+0wBQ=";
 
   mypy-boto3-efs =
-    buildMypyBoto3Package "efs" "1.36.0"
-      "sha256-5xK6JX8tM+3EDHC5Ma4G6fGYSf/9Q1V7O2YS+E20HOo=";
+    buildMypyBoto3Package "efs" "1.37.0"
+      "sha256-uKccWDS0zhFrs6CQ9ve6by4rYL43T6iFZ3rjNy7SiyI=";
 
   mypy-boto3-eks =
     buildMypyBoto3Package "eks" "1.36.16"
