From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python312Packages.mypy-boto3-fis: 1.35.59 -> 1.35.93
Date: Tue, 07 Jan 2025 08:44:27 +0000
Message-ID: <371726.patch.2c64ec3c0e1f@nixpkgs.nixlore.dev>
In-Reply-To: <371726@nixpkgs.nixlore.dev>
References: <371726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371726/commits/2c64ec3c0e1fa78a72a5157b465f5ccf3d66161f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 391371133631..6d1c020edb05 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -538,8 +538,8 @@ rec {
       "sha256-qIz0jMQYpQ0N0EcjDOGRzD0bqPeLVaJq0dzT7/xH9jA=";
 
   mypy-boto3-fis =
-    buildMypyBoto3Package "fis" "1.35.59"
-      "sha256-Wha+Y0/PXM87u4t2fXD36pe+SrEomr7V9TaxyED6jyA=";
+    buildMypyBoto3Package "fis" "1.35.93"
+      "sha256-jBVQYYUjnU8wbXW3XFSFCb/gnDOqkTgiAx8NCHN82tM=";
 
   mypy-boto3-fms =
     buildMypyBoto3Package "fms" "1.35.45"
