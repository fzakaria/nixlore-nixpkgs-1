From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] python312Packages.mypy-boto3-ce: 1.35.0 -> 1.35.22
Date: Wed, 18 Sep 2024 22:55:58 +0000
Message-ID: <342899.patch.c0afbf32a4f6@nixpkgs.nixlore.dev>
In-Reply-To: <342899@nixpkgs.nixlore.dev>
References: <342899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342899/commits/c0afbf32a4f6802546cd5a9c75a20cf0bc51c78e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index de6d7320f186..3678305fce93 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -182,8 +182,8 @@ rec {
       "sha256-scTtp5URLSljLwCJHu80+bUBL4LNW8zL+rOa9vBmPJE=";
 
   mypy-boto3-ce =
-    buildMypyBoto3Package "ce" "1.35.0"
-      "sha256-/nhw7TUfQmFmcm94Omgkp6/zAFGlvZIPCb7hKAtMoEI=";
+    buildMypyBoto3Package "ce" "1.35.22"
+      "sha256-1MB5ldBGqYDZMkYaEJ0nK+jM5q/TkcN3wllT1X8YnQc=";
 
   mypy-boto3-chime =
     buildMypyBoto3Package "chime" "1.35.0"
