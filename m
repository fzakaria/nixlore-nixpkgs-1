From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python312Packages.mypy-boto3-sns: 1.36.3 -> 1.37.0
Date: Fri, 21 Feb 2025 02:53:55 +0000
Message-ID: <383826.patch.48d8e6fa6d73@nixpkgs.nixlore.dev>
In-Reply-To: <383826@nixpkgs.nixlore.dev>
References: <383826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383826/commits/48d8e6fa6d73c595dbbf8283b2765f5eaafe6d8e
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e89d6cfb33ba..c716eb9cbd04 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1286,8 +1286,8 @@ rec {
       "sha256-FMyrkG+kWQZMN2zL2SA/QWQQ8UMUesdfCUQHupl61oA=";
 
   mypy-boto3-sns =
-    buildMypyBoto3Package "sns" "1.36.3"
-      "sha256-1SH0X0eIpMEdFxXf5sKvhX65T3ZksZdTo8ZW+xG6+m8=";
+    buildMypyBoto3Package "sns" "1.37.0"
+      "sha256-1VrtUyV443XdmOKZoxUnBAb+ezSs53JRvQdHd9aKR4g=";
 
   mypy-boto3-sqs =
     buildMypyBoto3Package "sqs" "1.36.0"
