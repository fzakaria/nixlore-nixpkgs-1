From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python312Packages.mypy-boto3-m2: 1.37.32 -> 1.38.0
Date: Wed, 23 Apr 2025 07:26:01 +0000
Message-ID: <401049.patch.a4294ba20aaf@nixpkgs.nixlore.dev>
In-Reply-To: <401049@nixpkgs.nixlore.dev>
References: <401049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401049/commits/a4294ba20aaf0417d5717f41dacb101dc800ad7f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0338743d3eb4..668018dbcb8f 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -826,8 +826,8 @@ rec {
       "sha256-1WWNqiCegFRTiDNLkMY7aTf/71/wyLRJwrspXg5M9KI=";
 
   mypy-boto3-m2 =
-    buildMypyBoto3Package "m2" "1.37.32"
-      "sha256-qPc2mLV9druDbQCzQwQ36B5F8HjQ05rBEOo/bkRSxUU=";
+    buildMypyBoto3Package "m2" "1.38.0"
+      "sha256-mj4MDgNiOIlfV1fdCQY2QZZ36YtXtHB0uzrM9nnaEKU=";
 
   mypy-boto3-machinelearning =
     buildMypyBoto3Package "machinelearning" "1.37.0"
