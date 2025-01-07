From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] python312Packages.mypy-boto3-elbv2: 1.35.68 -> 1.35.93
Date: Tue, 07 Jan 2025 08:44:16 +0000
Message-ID: <371726.patch.8ede1bba4228@nixpkgs.nixlore.dev>
In-Reply-To: <371726@nixpkgs.nixlore.dev>
References: <371726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371726/commits/8ede1bba4228f47fe05d5e126e6dfd38837aabd8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c432cb57f3b5..ec9df36d3102 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -494,8 +494,8 @@ rec {
       "sha256-7oRbGhNoJTA0S3zufRbjdp1thBd1lEWb14jn36eVZ8g=";
 
   mypy-boto3-elbv2 =
-    buildMypyBoto3Package "elbv2" "1.35.68"
-      "sha256-z+biZDKiB+Bemi7ATIpcRIb+JbVtZWU/pMo736Orjv4=";
+    buildMypyBoto3Package "elbv2" "1.35.93"
+      "sha256-YR2AtGkB684XznIdxKs542Qo4dVrNMRbO9t+Uj32/RQ=";
 
   mypy-boto3-emr =
     buildMypyBoto3Package "emr" "1.35.68"
