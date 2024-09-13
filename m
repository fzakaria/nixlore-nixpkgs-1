From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/17] python312Packages.mypy-boto3-synthetics: 1.35.0 -> 1.35.18
Date: Fri, 13 Sep 2024 12:13:15 +0000
Message-ID: <341574.patch.200cba26645d@nixpkgs.nixlore.dev>
In-Reply-To: <341574@nixpkgs.nixlore.dev>
References: <341574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341574/commits/200cba26645d5e5ab7ed36de7b727a940cccf503
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ac028abb008f..5223fdf5731f 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1346,8 +1346,8 @@ rec {
       "sha256-72VjJGOWAphFUZfMxzSaYyycUtoL1St08G/SAEhDriQ=";
 
   mypy-boto3-synthetics =
-    buildMypyBoto3Package "synthetics" "1.35.0"
-      "sha256-mYgbBllheierTfGH+K8PlpxMoMxGSX+6dckcAsrFeHg=";
+    buildMypyBoto3Package "synthetics" "1.35.18"
+      "sha256-p/jKkj4a1vUkgfmUAkKY6nbDKKaBNAJeuFOea7Uvq7M=";
 
   mypy-boto3-textract =
     buildMypyBoto3Package "textract" "1.35.0"
