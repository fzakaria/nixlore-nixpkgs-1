From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python312Packages.mypy-boto3-dms: 1.37.0 -> 1.37.4
Date: Sat, 01 Mar 2025 09:30:57 +0000
Message-ID: <386021.patch.63b61d2738ae@nixpkgs.nixlore.dev>
In-Reply-To: <386021@nixpkgs.nixlore.dev>
References: <386021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386021/commits/63b61d2738aeb6d4e46a18c8ce5922cea5b3dbde
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0839227eed0b..fd130472a5af 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -414,8 +414,8 @@ rec {
       "sha256-XUl7lWJvL6safxXCh1bLWz6SJbSqoY0gzLkrhm2rgJc=";
 
   mypy-boto3-dms =
-    buildMypyBoto3Package "dms" "1.37.0"
-      "sha256-h+Hh/vPvbS8L4dGnUvH0THMY3mWTd419jXrOclSF4/Y=";
+    buildMypyBoto3Package "dms" "1.37.4"
+      "sha256-GQxq0/FfkLrojbsPpkrmgHmg0B4v0Jj5sluZoeyQqGg=";
 
   mypy-boto3-docdb =
     buildMypyBoto3Package "docdb" "1.37.0"
