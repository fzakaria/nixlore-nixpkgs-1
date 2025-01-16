From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] python312Packages.mypy-boto3-elb: 1.35.93 -> 1.36.0
Date: Thu, 16 Jan 2025 09:06:30 +0000
Message-ID: <374262.patch.a92fbc18568b@nixpkgs.nixlore.dev>
In-Reply-To: <374262@nixpkgs.nixlore.dev>
References: <374262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374262/commits/a92fbc18568b7ffb1fcb6653e4a90cc732c327b0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c6a2417da60a..1c7c8736648b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -490,8 +490,8 @@ rec {
       "sha256-uJa3jqLs1PT+JnqoULgS+BhJq2puEQeI+8ai9jfiw44=";
 
   mypy-boto3-elb =
-    buildMypyBoto3Package "elb" "1.35.93"
-      "sha256-7oRbGhNoJTA0S3zufRbjdp1thBd1lEWb14jn36eVZ8g=";
+    buildMypyBoto3Package "elb" "1.36.0"
+      "sha256-jfF0FDyLYqOObAjD5NOzDeyVIx0yQ9PpWmGXPR6S8i0=";
 
   mypy-boto3-elbv2 =
     buildMypyBoto3Package "elbv2" "1.35.93"
