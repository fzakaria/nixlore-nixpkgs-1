From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python312Packages.mypy-boto3-ssm-sap: 1.35.1 -> 1.35.85
Date: Sat, 21 Dec 2024 21:02:13 +0000
Message-ID: <367214.patch.1905f952cac9@nixpkgs.nixlore.dev>
In-Reply-To: <367214@nixpkgs.nixlore.dev>
References: <367214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367214/commits/1905f952cac9b46e05cd8d27a93551cdc92e3e3b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 303b97886ab4..8f6a03dec5f1 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1306,8 +1306,8 @@ rec {
       "sha256-sMJnd2csYnc0MxS36LdvHuvmYax+zEKWLiSRMNMzV8o=";
 
   mypy-boto3-ssm-sap =
-    buildMypyBoto3Package "ssm-sap" "1.35.1"
-      "sha256-OG2416B70WCHMhuWykf1LZWufgn0pB4EsLhydVYH/pY=";
+    buildMypyBoto3Package "ssm-sap" "1.35.85"
+      "sha256-tJsviLQ9oCvDfIp5+KZF/CGwmuhlhVIf6EsEdDNdqJU=";
 
   mypy-boto3-sso =
     buildMypyBoto3Package "sso" "1.35.0"
