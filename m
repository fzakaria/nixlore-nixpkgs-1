From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/32] python312Packages.mypy-boto3-ecs: 1.38.36 -> 1.38.41
Date: Thu, 19 Jun 2025 18:29:32 +0000
Message-ID: <418225.patch.23427e4db218@nixpkgs.nixlore.dev>
In-Reply-To: <418225@nixpkgs.nixlore.dev>
References: <418225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418225/commits/23427e4db21846713a007df14cace8674775b23d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 539a336a1d91..576d802fb31d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -462,8 +462,8 @@ rec {
       "sha256-aSZu8mxsTho4pvWWbNwlJf0IROjqjTlIUEE5DJkAje4=";
 
   mypy-boto3-ecs =
-    buildMypyBoto3Package "ecs" "1.38.36"
-      "sha256-zHlR/wT0ImcaR1vU07ryhW2Al+EOf+2RFlUHf5n8VoI=";
+    buildMypyBoto3Package "ecs" "1.38.41"
+      "sha256-fvU+ncStVtcANZTdU9vtF3lYZnSPy05Vm/+3u309q9g=";
 
   mypy-boto3-efs =
     buildMypyBoto3Package "efs" "1.38.33"
