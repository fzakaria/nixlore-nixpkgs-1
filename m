From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.mypy-boto3-resource-explorer-2: 1.38.0 -> 1.38.1
Date: Thu, 24 Apr 2025 09:06:14 +0000
Message-ID: <401359.patch.429b649849d1@nixpkgs.nixlore.dev>
In-Reply-To: <401359@nixpkgs.nixlore.dev>
References: <401359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401359/commits/429b649849d15eb532e27918c87c13d0b795419c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3f78fbc25130..fce5b33c7051 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1114,8 +1114,8 @@ rec {
       "sha256-xJSQ4m36XC98qB7wSgKcjIK4knHvf7pL47xxIiKInsc=";
 
   mypy-boto3-resource-explorer-2 =
-    buildMypyBoto3Package "resource-explorer-2" "1.38.0"
-      "sha256-4rtUq243gD3EY4073lxxHiyGpvmkVm4d61gvewJuKos=";
+    buildMypyBoto3Package "resource-explorer-2" "1.38.1"
+      "sha256-TIahRC+cMQXpduzw6iQmBRXh/l7vDNsLAf0OlxDPSCU=";
 
   mypy-boto3-resource-groups =
     buildMypyBoto3Package "resource-groups" "1.38.0"
