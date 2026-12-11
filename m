From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.mypy-boto3-omics: 1.44.8 -> 1.44.23
Date: Fri, 11 Dec 2026 15:52:44 +0000
Message-ID: <600860.patch.1745729636f1@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/1745729636f1d6c0d60f640c10887a932494fdd9
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ce02ccf65d96..82abd7762ec9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -962,8 +962,8 @@ in
       "sha256-ROzgOlpPC8J/c/LB+KX8K51ejz+llRXupUVeIHm+iaQ=";
 
   mypy-boto3-omics =
-    buildMypyBoto3Package "omics" "1.44.8"
-      "sha256-aayMSJLVM6nYM56RpFTPjPf1A6b9eBV3Eo++jXevBn8=";
+    buildMypyBoto3Package "omics" "1.44.23"
+      "sha256-yaIaous4FESkWBRwcaDifcwuxYUHE3WMRoV8ZSNwheE=";
 
   mypy-boto3-opensearch =
     buildMypyBoto3Package "opensearch" "1.44.13"
