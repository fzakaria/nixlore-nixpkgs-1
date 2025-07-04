From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python312Packages.mypy-boto3-glacier: 1.38.0 -> 1.39.0
Date: Fri, 04 Jul 2025 15:38:08 +0000
Message-ID: <422448.patch.dff7eed294e9@nixpkgs.nixlore.dev>
In-Reply-To: <422448@nixpkgs.nixlore.dev>
References: <422448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422448/commits/dff7eed294e90648fb0968f67c65fc4ee72bc067
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7202662c71dc..0fc45d3de150 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -566,8 +566,8 @@ rec {
       "sha256-JEPu7qr5y7dFmbt03bFwODCTwQQEewHy21sqdW9/LZk=";
 
   mypy-boto3-glacier =
-    buildMypyBoto3Package "glacier" "1.38.0"
-      "sha256-fFCo7FH66z7YG4f8O7Whl01/kGSZVZ0MS4FTIEmDpaM=";
+    buildMypyBoto3Package "glacier" "1.39.0"
+      "sha256-JAfdHmdRyy6hnI4jBDqKLwvPUxVjW+4wII6Yokg23YQ=";
 
   mypy-boto3-globalaccelerator =
     buildMypyBoto3Package "globalaccelerator" "1.38.0"
