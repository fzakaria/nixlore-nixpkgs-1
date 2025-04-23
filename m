From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python312Packages.mypy-boto3-finspace-data: 1.37.0 -> 1.38.0
Date: Wed, 23 Apr 2025 07:24:49 +0000
Message-ID: <401049.patch.188f114a4269@nixpkgs.nixlore.dev>
In-Reply-To: <401049@nixpkgs.nixlore.dev>
References: <401049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401049/commits/188f114a4269115304d26101ff3fb904606b2aac
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 81ce631ea250..dcd2579265e5 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -530,8 +530,8 @@ rec {
       "sha256-ubK2DXl4Cb6dADV4bAyjJYww0OqaAOwtIkt0HY46rZk=";
 
   mypy-boto3-finspace-data =
-    buildMypyBoto3Package "finspace-data" "1.37.0"
-      "sha256-MNUVaGlc2+UUEePFnslKpti//rJddHW4NZ8yZdOuQBU=";
+    buildMypyBoto3Package "finspace-data" "1.38.0"
+      "sha256-0Ln8pT0rhaR4xXe4gLPKQWuzuq2WJ1IyhvpUf3YKehM=";
 
   mypy-boto3-firehose =
     buildMypyBoto3Package "firehose" "1.37.38"
