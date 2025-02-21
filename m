From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 014/100] python312Packages.mypy-boto3-simspaceweaver: 1.36.0 -> 1.37.0
Date: Fri, 21 Feb 2025 02:53:50 +0000
Message-ID: <383826.patch.e320b4913826@nixpkgs.nixlore.dev>
In-Reply-To: <383826@nixpkgs.nixlore.dev>
References: <383826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383826/commits/e320b491382644b1ab11a683c27b99975d53434c
X-GitHub-Login: siphc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 341bbfe41371..f68694ce98bf 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1266,8 +1266,8 @@ rec {
       "sha256-SXv8A4Q3vFUXZ/gv8fQ0+HbvVRdClyBVt4x/bDUv4ns=";
 
   mypy-boto3-simspaceweaver =
-    buildMypyBoto3Package "simspaceweaver" "1.36.0"
-      "sha256-FcrE51N0aYbvv7JclXPen7L3+uv2h5Yhgh9/M4UwmX8=";
+    buildMypyBoto3Package "simspaceweaver" "1.37.0"
+      "sha256-XBBF9usRMGeQhfDttw11yGfDGituZsfR1AZsn9jiI+4=";
 
   mypy-boto3-sms =
     buildMypyBoto3Package "sms" "1.36.0"
