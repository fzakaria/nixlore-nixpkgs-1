From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python312Packages.mypy-boto3-lightsail: 1.34.75 -> 1.35.0
Date: Sat, 13 Apr 2024 18:29:41 +0000
Message-ID: <303877.patch.ccf66ab974e8@nixpkgs.nixlore.dev>
In-Reply-To: <303877@nixpkgs.nixlore.dev>
References: <303877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303877/commits/ccf66ab974e8a5925dcf10ed787ee4124ab0d129
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 27a4af4ed87d..3aefd51bf360 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -819,8 +819,8 @@ rec {
       "sha256-1xu8CxA0xJeHPjAkAr6+csVax9Kzuzc0DdZkTu7iVWI=";
 
   mypy-boto3-lightsail =
-    buildMypyBoto3Package "lightsail" "1.34.75"
-      "sha256-ICBUixptVS5sWBHgYms9GgrY2XQblTZkq3Qr614qZMc=";
+    buildMypyBoto3Package "lightsail" "1.35.0"
+      "sha256-+5GMpqC4EY+1atRrP0D+KweA7mvHSwZ9kKvrVDDP+HU=";
 
   mypy-boto3-location =
     buildMypyBoto3Package "location" "1.34.18"
