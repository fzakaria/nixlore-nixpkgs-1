From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python312Packages.mypy-boto3-iotevents: 1.35.93 -> 1.36.0
Date: Thu, 16 Jan 2025 09:07:11 +0000
Message-ID: <374262.patch.fa5338e4ad8b@nixpkgs.nixlore.dev>
In-Reply-To: <374262@nixpkgs.nixlore.dev>
References: <374262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374262/commits/fa5338e4ad8b681216ed601e0ae4c2ee6c602213
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e3916881ed63..88224b5d5518 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -662,8 +662,8 @@ rec {
       "sha256-tSSMUqBE5e9gopcvm3PxxePwiiLBkjaYyu6D66GoFyI=";
 
   mypy-boto3-iotevents =
-    buildMypyBoto3Package "iotevents" "1.35.93"
-      "sha256-vr/U3mjDol42+heZBKgAGcCoy4RLOK5wUauflCXl418=";
+    buildMypyBoto3Package "iotevents" "1.36.0"
+      "sha256-XafQ3MRL9IHWfp3mCqUjFGrwRiUzcOKaumglpwix9vU=";
 
   mypy-boto3-iotevents-data =
     buildMypyBoto3Package "iotevents-data" "1.35.93"
