From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.mypy-boto3-lambda: 1.44.21 -> 1.44.22
Date: Fri, 11 Dec 2026 15:52:42 +0000
Message-ID: <600860.patch.8827246ec04f@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/8827246ec04f406fcd97a586866aa68f90a3e8aa
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 6e3f8bb68e82..4c22a37b9a8a 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -766,8 +766,8 @@ in
       "sha256-t/vtn0eeQUYkb4mbZdPFsa7E5ke67gv46dxsvZahqVc=";
 
   mypy-boto3-lambda =
-    buildMypyBoto3Package "lambda" "1.44.21"
-      "sha256-kzxHT9ChVArNqwRs+M2FBkCGRL05heY29nCVhaTE9pg=";
+    buildMypyBoto3Package "lambda" "1.44.22"
+      "sha256-rHYAF53wUEwRbErVyRm+WhsnyY+AlOHKgXi2MybQR5Q=";
 
   mypy-boto3-lex-models =
     buildMypyBoto3Package "lex-models" "1.44.0"
