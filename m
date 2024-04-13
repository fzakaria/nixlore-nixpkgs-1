From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python312Packages.mypy-boto3-gamelift: 1.34.1 -> 1.35.0
Date: Sat, 13 Apr 2024 18:28:41 +0000
Message-ID: <303877.patch.4c3d593383bc@nixpkgs.nixlore.dev>
In-Reply-To: <303877@nixpkgs.nixlore.dev>
References: <303877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303877/commits/4c3d593383bc5e4533f7cbcf511a60885a4b84c3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b22978b9b975..0be0d269ad99 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -567,8 +567,8 @@ rec {
       "sha256-GG3k2Lrl8zTgYcwxt2ccb30KE7Fm8o41zVxbvEeYIy0=";
 
   mypy-boto3-gamelift =
-    buildMypyBoto3Package "gamelift" "1.34.1"
-      "sha256-EUdVrcriXRUqjcyKzyuoIdDTxMSAdyKcnbJ96s/Y8Uc=";
+    buildMypyBoto3Package "gamelift" "1.35.0"
+      "sha256-GtxGMKCKkwIZHROvHXx5C17dWXSV5+v8kEEuPe6iUsU=";
 
   mypy-boto3-gamesparks =
     buildMypyBoto3Package "gamesparks" "1.28.36"
