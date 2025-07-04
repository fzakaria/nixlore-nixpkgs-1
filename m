From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python312Packages.mypy-boto3-forecast: 1.38.0 -> 1.39.0
Date: Fri, 04 Jul 2025 15:38:03 +0000
Message-ID: <422448.patch.a4cd61e72052@nixpkgs.nixlore.dev>
In-Reply-To: <422448@nixpkgs.nixlore.dev>
References: <422448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422448/commits/a4cd61e72052424d188d28d091a15dc62f8f0e83
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d92f70d724d3..3199ca0ccbe4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -546,8 +546,8 @@ rec {
       "sha256-qY9juGnpzIcczhEa4r0+HG4njqRqxiko1j7kcqOE50s=";
 
   mypy-boto3-forecast =
-    buildMypyBoto3Package "forecast" "1.38.0"
-      "sha256-9In2nEPnoxv5HGF9/2Nr7t1Jy7NCJ24dwKRSTC7Aygc=";
+    buildMypyBoto3Package "forecast" "1.39.0"
+      "sha256-ugvQqCDYOPldxeIuK53SGHuIgtPR2IRER2Qw/vA5/oU=";
 
   mypy-boto3-forecastquery =
     buildMypyBoto3Package "forecastquery" "1.38.0"
