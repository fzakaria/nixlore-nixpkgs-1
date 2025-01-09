From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.mypy-boto3-rds: 1.35.93 -> 1.35.95
Date: Thu, 09 Jan 2025 19:31:17 +0000
Message-ID: <372464.patch.21245b84cd17@nixpkgs.nixlore.dev>
In-Reply-To: <372464@nixpkgs.nixlore.dev>
References: <372464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372464/commits/21245b84cd17ecbab4b595516f9064f6d3258d04
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ef4ebd4d79f0..9465170cc668 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1086,8 +1086,8 @@ rec {
       "sha256-VECkUIkz/tUtKaiRTpi+gcNYpkI9DugZDFZ13ZjL558=";
 
   mypy-boto3-rds =
-    buildMypyBoto3Package "rds" "1.35.93"
-      "sha256-S+8+by+OVPbcXL0ZC3rf0XEhEp051oItzpVwEQREdcA=";
+    buildMypyBoto3Package "rds" "1.35.95"
+      "sha256-rRukdIPIrpdv4S9+EIndBDp2b4uoWP9cRIV9q1RwL9M=";
 
   mypy-boto3-rds-data =
     buildMypyBoto3Package "rds-data" "1.35.93"
