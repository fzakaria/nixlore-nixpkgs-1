From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python312Packages.mypy-boto3-location: 1.34.18 -> 1.35.0
Date: Sat, 13 Apr 2024 18:29:42 +0000
Message-ID: <303877.patch.1be7c8840805@nixpkgs.nixlore.dev>
In-Reply-To: <303877@nixpkgs.nixlore.dev>
References: <303877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303877/commits/1be7c8840805f1141962de0fc5817953817a249f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3aefd51bf360..bcc1613dcdbc 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -823,8 +823,8 @@ rec {
       "sha256-+5GMpqC4EY+1atRrP0D+KweA7mvHSwZ9kKvrVDDP+HU=";
 
   mypy-boto3-location =
-    buildMypyBoto3Package "location" "1.34.18"
-      "sha256-rsjIGenXgdEdgxvilA3IKJkYkpDDQNDfjDQRoj/mxSU=";
+    buildMypyBoto3Package "location" "1.35.0"
+      "sha256-6Vs5eRibHCZvDDIcIEThPa6T1OmfJXjLg4GAZlworsM=";
 
   mypy-boto3-logs =
     buildMypyBoto3Package "logs" "1.34.66"
