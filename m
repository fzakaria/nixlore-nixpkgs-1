From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python312Packages.mypy-boto3-fis: 1.38.0 -> 1.39.0
Date: Fri, 04 Jul 2025 15:38:01 +0000
Message-ID: <422448.patch.42390790ee02@nixpkgs.nixlore.dev>
In-Reply-To: <422448@nixpkgs.nixlore.dev>
References: <422448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422448/commits/42390790ee02c9b89c08e30684d4fe75cb092c53
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 75cd8ed71447..df400ce62ba3 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -538,8 +538,8 @@ rec {
       "sha256-90dfHA5XIsXtnVEKNHxu3RtjORzKZiTEKhPCwwXsMsU=";
 
   mypy-boto3-fis =
-    buildMypyBoto3Package "fis" "1.38.0"
-      "sha256-fdg4ZXLqmI8HNrgw6brsOzvTg/YicwyRuQcePguzcPA=";
+    buildMypyBoto3Package "fis" "1.39.0"
+      "sha256-HJqoxu/zqPSIKcBkYj2XovrmEYAbjBjjlY0NFgTcbS8=";
 
   mypy-boto3-fms =
     buildMypyBoto3Package "fms" "1.38.0"
