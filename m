From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python312Packages.mypy-boto3-outposts: 1.35.58 -> 1.35.63
Date: Sun, 17 Nov 2024 08:08:54 +0000
Message-ID: <356661.patch.e054c9b44e98@nixpkgs.nixlore.dev>
In-Reply-To: <356661@nixpkgs.nixlore.dev>
References: <356661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356661/commits/e054c9b44e981a855cfec8a52ac0dbc1accf6f21
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 259b3f8b79f8..d24eb86ac3c0 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -994,8 +994,8 @@ rec {
       "sha256-PdOH3KaQn9d455qCR565qFlyCb8t7R8x8wXBebHgtt8=";
 
   mypy-boto3-outposts =
-    buildMypyBoto3Package "outposts" "1.35.58"
-      "sha256-L1Kge8GPBYFN7HkTimCTvBOEf1ge1s7FWa4nMM6gypU=";
+    buildMypyBoto3Package "outposts" "1.35.63"
+      "sha256-0hsu95WJJ0vIsfHyQIdV1cCSz6czd3yjgBWTv9cTee4=";
 
   mypy-boto3-panorama =
     buildMypyBoto3Package "panorama" "1.35.0"
