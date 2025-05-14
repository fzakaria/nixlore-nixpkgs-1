From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/17] python312Packages.mypy-boto3-mediaconvert: 1.38.9 -> 1.38.16
Date: Wed, 14 May 2025 18:36:21 +0000
Message-ID: <407103.patch.ad9ee74656f2@nixpkgs.nixlore.dev>
In-Reply-To: <407103@nixpkgs.nixlore.dev>
References: <407103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407103/commits/ad9ee74656f2dfb2e601b4f440a4d30ced54b6f5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0449013538e5..86a70c62e650 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -862,8 +862,8 @@ rec {
       "sha256-F6Yv7tgHnzgsekH7HJ8s7/Kpq1JiZkHs+qZEez5snUI=";
 
   mypy-boto3-mediaconvert =
-    buildMypyBoto3Package "mediaconvert" "1.38.9"
-      "sha256-n6yMEzEVwlorfkyPVf3wYsNjbTVvujEd6GR/SRPTCOk=";
+    buildMypyBoto3Package "mediaconvert" "1.38.16"
+      "sha256-13hTO6ZkJl+6IuEjJFl4Yy0McVURcRxfeefzgPnrULs=";
 
   mypy-boto3-medialive =
     buildMypyBoto3Package "medialive" "1.38.14"
