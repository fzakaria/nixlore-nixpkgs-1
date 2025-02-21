From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python312Packages.mypy-boto3-sms-voice: 1.36.0 -> 1.37.0
Date: Fri, 21 Feb 2025 02:53:52 +0000
Message-ID: <383826.patch.e2a834eac805@nixpkgs.nixlore.dev>
In-Reply-To: <383826@nixpkgs.nixlore.dev>
References: <383826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383826/commits/e2a834eac8051ce2ec7ef09df2fe667160c03054
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d3a04e3faa83..8c893935fd2c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1274,8 +1274,8 @@ rec {
       "sha256-gZw4C1ZQyItwrb/FSvi0ceLETMO+hkC5pAqt0s3c/fg=";
 
   mypy-boto3-sms-voice =
-    buildMypyBoto3Package "sms-voice" "1.36.0"
-      "sha256-ZlytTF14VELeSYBTGuBWwlyxw9hz0J4GEA80+kF37wY=";
+    buildMypyBoto3Package "sms-voice" "1.37.0"
+      "sha256-BOr9Z7pTzVV25ihSAlHdvYR8y6AGDGe9WvbNetJER5M=";
 
   mypy-boto3-snow-device-management =
     buildMypyBoto3Package "snow-device-management" "1.36.0"
