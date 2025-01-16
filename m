From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python312Packages.mypy-boto3-keyspaces: 1.35.93 -> 1.36.0
Date: Thu, 16 Jan 2025 09:07:27 +0000
Message-ID: <374262.patch.43c32b324558@nixpkgs.nixlore.dev>
In-Reply-To: <374262@nixpkgs.nixlore.dev>
References: <374262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374262/commits/43c32b3245580eaa3cb0f17b309a915e2b3978a9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 64cdb1adfa62..99d2785620e3 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -726,8 +726,8 @@ rec {
       "sha256-2g30YUUGHrp4MNXKCOGOWrCCnkCqLZpg3f2DPbDHzhY=";
 
   mypy-boto3-keyspaces =
-    buildMypyBoto3Package "keyspaces" "1.35.93"
-      "sha256-BSXcQOv0yAYNw64fClbZbaR4JME9ERIY2+RZuefs2hg=";
+    buildMypyBoto3Package "keyspaces" "1.36.0"
+      "sha256-NlL6/Q9jx0ZBmF/lSGgiFPndOleCMYGZMn5E2cTMuJ4=";
 
   mypy-boto3-kinesis =
     buildMypyBoto3Package "kinesis" "1.35.93"
