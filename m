From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.mypy-boto3-pca-connector-ad: 1.44.0 -> 1.44.23
Date: Fri, 11 Dec 2026 15:52:46 +0000
Message-ID: <600860.patch.afcbfd267ea3@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/afcbfd267ea345c546293fe26cb0a0650c4bc780
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 6584433a9ef6..5ec93a3d2e98 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1006,8 +1006,8 @@ in
       "sha256-2WSVlCn1MMY6ISe5WRyc4Pi9I/i0LgfriADISbtXGOA=";
 
   mypy-boto3-pca-connector-ad =
-    buildMypyBoto3Package "pca-connector-ad" "1.44.0"
-      "sha256-tF8hJ/SRQxdpW9UdaSzzHW71FOUb+t9sQzFpFLfk/wY=";
+    buildMypyBoto3Package "pca-connector-ad" "1.44.23"
+      "sha256-eC+bYUoydddw23tgjiR71g01zuDGEhpmCPowImWrK+c=";
 
   mypy-boto3-personalize =
     buildMypyBoto3Package "personalize" "1.44.0"
