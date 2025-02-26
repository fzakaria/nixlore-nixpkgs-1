From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python312Packages.mypy-boto3-machinelearning: 1.36.0 -> 1.37.0
Date: Wed, 26 Feb 2025 16:36:27 +0000
Message-ID: <385292.patch.b8441bca23e4@nixpkgs.nixlore.dev>
In-Reply-To: <385292@nixpkgs.nixlore.dev>
References: <385292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385292/commits/b8441bca23e474cde8c3235f18993e81ac7d949c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 6de4970a69a4..29b9d634371b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -830,8 +830,8 @@ rec {
       "sha256-c0wUJOVedNNLLYW7w0ZG9Dcpl+w+OkQylTSLxipBN/8=";
 
   mypy-boto3-machinelearning =
-    buildMypyBoto3Package "machinelearning" "1.36.0"
-      "sha256-qk6euuMYqJx9Nas49Ve+lFwmI0dOKVg04YZJspzdjqw=";
+    buildMypyBoto3Package "machinelearning" "1.37.0"
+      "sha256-YTn8EOB9T+drHaHp6ET7Nh6HqPRnd2B5NMdy+HiZZxI=";
 
   mypy-boto3-macie2 =
     buildMypyBoto3Package "macie2" "1.36.0"
