From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python312Packages.mypy-boto3-waf: 1.36.0 -> 1.37.0
Date: Fri, 21 Feb 2025 02:54:21 +0000
Message-ID: <383826.patch.dc1123ce8085@nixpkgs.nixlore.dev>
In-Reply-To: <383826@nixpkgs.nixlore.dev>
References: <383826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383826/commits/dc1123ce8085c18565f8741b25c9a8d205a07f09
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 229df458f015..100a28adf6f1 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1390,8 +1390,8 @@ rec {
       "sha256-MD0cDJFNwAaqF65SUTeQBFaSfk/sUaL8owRKJGxtG10=";
 
   mypy-boto3-waf =
-    buildMypyBoto3Package "waf" "1.36.0"
-      "sha256-3Y3/m25jH83b45h/5/ArmUzpGWL1O7j2Yrf3JB+oKHA=";
+    buildMypyBoto3Package "waf" "1.37.0"
+      "sha256-OWi6mpOe/tsX6e4mL5PldT7WNNdCk8VpmKJYhOUwgpk=";
 
   mypy-boto3-waf-regional =
     buildMypyBoto3Package "waf-regional" "1.36.0"
