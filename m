From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python312Packages.mypy-boto3-inspector: 1.35.93 -> 1.36.0
Date: Thu, 16 Jan 2025 09:07:03 +0000
Message-ID: <374262.patch.13bd3227e930@nixpkgs.nixlore.dev>
In-Reply-To: <374262@nixpkgs.nixlore.dev>
References: <374262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374262/commits/13bd3227e9306adb0c6134fc755a74d28218a751
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5c766eb77520..531ab0d6f93d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -622,8 +622,8 @@ rec {
       "sha256-ZF20ZT+H4hlPoXll7Nmfcqn1FY7C5/3WcmzrIre8fvg=";
 
   mypy-boto3-inspector =
-    buildMypyBoto3Package "inspector" "1.35.93"
-      "sha256-R4ksUkE7JINvc0PdAn/CBIMCUPH7eJV1zBjhZryuVcg=";
+    buildMypyBoto3Package "inspector" "1.36.0"
+      "sha256-FH0ZCCvDp2nb0HQ+2JiiurdsHR5Xc2sY9q+w8/U+kDc=";
 
   mypy-boto3-inspector2 =
     buildMypyBoto3Package "inspector2" "1.35.93"
