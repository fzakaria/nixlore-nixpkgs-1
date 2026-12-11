From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.mypy-boto3-eks: 1.44.17 -> 1.44.22
Date: Fri, 11 Dec 2026 15:52:37 +0000
Message-ID: <600860.patch.f6c77eb8b08d@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/f6c77eb8b08dd5f0f366686744bfa222b225954b
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4546132e7aad..09cc546b8585 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -467,8 +467,8 @@ in
       "sha256-j0g+9OE1tK38IyptINdZ2V/UK8uOnfpBmq/j0pGhhSo=";
 
   mypy-boto3-eks =
-    buildMypyBoto3Package "eks" "1.44.17"
-      "sha256-rfgQCHEh7yhsevbPQ/+EHIsZx431IGOzUOdS31Pxu8E=";
+    buildMypyBoto3Package "eks" "1.44.22"
+      "sha256-D9li2MyTd1t3rLxFi+mlE98TBad2V/J+I597DSo84so=";
 
   mypy-boto3-elastic-inference =
     buildMypyBoto3Package "elastic-inference" "1.36.0"
