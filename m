From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.mypy-boto3-healthlake: 1.44.0 -> 1.44.22
Date: Fri, 11 Dec 2026 15:52:39 +0000
Message-ID: <600860.patch.5543e5fdad1f@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/5543e5fdad1fe9913693923f82049c8589680502
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b548da1bcfe5..66001d8dba8e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -598,8 +598,8 @@ in
       "sha256-2nLBQuAO8n7pyEOwC8TtVJavmTleykKJS0w+DSSG+qk=";
 
   mypy-boto3-healthlake =
-    buildMypyBoto3Package "healthlake" "1.44.0"
-      "sha256-3ebU3awqDP7MC30zPAQrzf1nR6IK80K+b1kUum6HcG0=";
+    buildMypyBoto3Package "healthlake" "1.44.22"
+      "sha256-k2WkqEhGnJ+8umCwAg/JM86R7WBLNfKkA/x8LLXU34Y=";
 
   mypy-boto3-iam =
     buildMypyBoto3Package "iam" "1.44.20"
