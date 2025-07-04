From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python312Packages.mypy-boto3-lookoutvision: 1.38.0 -> 1.39.0
Date: Fri, 04 Jul 2025 15:39:10 +0000
Message-ID: <422448.patch.c244f5484901@nixpkgs.nixlore.dev>
In-Reply-To: <422448@nixpkgs.nixlore.dev>
References: <422448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422448/commits/c244f5484901c5409af8c252928e196de2a34e6b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b32e31879f90..43050c75a612 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -822,8 +822,8 @@ rec {
       "sha256-vcbKaQoyk/Z6RdmPrfNggyw9Y5fRcrjdBLWNwzPsZkY=";
 
   mypy-boto3-lookoutvision =
-    buildMypyBoto3Package "lookoutvision" "1.38.0"
-      "sha256-1WWNqiCegFRTiDNLkMY7aTf/71/wyLRJwrspXg5M9KI=";
+    buildMypyBoto3Package "lookoutvision" "1.39.0"
+      "sha256-pDw22yb/QACFekLOTYBiqaL6Jl7L1kPetKXt9l4qaWg=";
 
   mypy-boto3-m2 =
     buildMypyBoto3Package "m2" "1.38.0"
