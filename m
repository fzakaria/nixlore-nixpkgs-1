From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python312Packages.mypy-boto3-sso-admin: 1.36.0 -> 1.37.0
Date: Fri, 21 Feb 2025 02:54:02 +0000
Message-ID: <383826.patch.f7db4cc146f8@nixpkgs.nixlore.dev>
In-Reply-To: <383826@nixpkgs.nixlore.dev>
References: <383826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383826/commits/f7db4cc146f82be8062f01d2cef97cdf2c7f04c5
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 23cd1317f581..e3e240c5a58e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1314,8 +1314,8 @@ rec {
       "sha256-a0607aluZZpy4QctAo+TtJWguDSi+1gQWPqday1TC20=";
 
   mypy-boto3-sso-admin =
-    buildMypyBoto3Package "sso-admin" "1.36.0"
-      "sha256-SdY+ZIHzE7P2riMhr9MbiPISKx8eK0uXH8R8eSFY7Yo=";
+    buildMypyBoto3Package "sso-admin" "1.37.0"
+      "sha256-y4IyBLiayIZObpAK/to12GaqhDqiKnJDta+038BdNSg=";
 
   mypy-boto3-sso-oidc =
     buildMypyBoto3Package "sso-oidc" "1.36.6"
