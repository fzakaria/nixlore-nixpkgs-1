From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python312Packages.mypy-boto3-sso: 1.36.0 -> 1.37.0
Date: Fri, 21 Feb 2025 02:54:01 +0000
Message-ID: <383826.patch.477ac79c8643@nixpkgs.nixlore.dev>
In-Reply-To: <383826@nixpkgs.nixlore.dev>
References: <383826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383826/commits/477ac79c8643eb7942b1bed26e20ceeae6e4c4a8
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 11893200d509..23cd1317f581 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1310,8 +1310,8 @@ rec {
       "sha256-RAyyemwp05G1VPwlA/zc7Jv2OrWFiTTRy9d65lgUV9I=";
 
   mypy-boto3-sso =
-    buildMypyBoto3Package "sso" "1.36.0"
-      "sha256-+OEtYj5bnfafzuXqa4nRBUXZAPg/9F7+J/qGcP36zFs=";
+    buildMypyBoto3Package "sso" "1.37.0"
+      "sha256-a0607aluZZpy4QctAo+TtJWguDSi+1gQWPqday1TC20=";
 
   mypy-boto3-sso-admin =
     buildMypyBoto3Package "sso-admin" "1.36.0"
