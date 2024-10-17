From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: 4.3.7 -> 4.4.1
Date: Thu, 17 Oct 2024 21:17:01 +0000
Message-ID: <349370.patch.ba62342af9b6@nixpkgs.nixlore.dev>
In-Reply-To: <349370@nixpkgs.nixlore.dev>
References: <349370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349370/commits/ba62342af9b6e8d3535e80d733ef8f742b8acf2a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/prowler-cloud/prowler/releases/tag/4.4.1
---
 pkgs/by-name/pr/prowler/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index 5c0b1dca351f..de0cfe6a2614 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "prowler";
-  version = "4.3.7";
+  version = "4.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "prowler";
     rev = "refs/tags/${version}";
-    hash = "sha256-hzkG0cHNR1t2/8OflRvF44rCl4UeMTq1Vw8sRdcl/WE=";
+    hash = "sha256-9pqp9DJKvzOzApWuSXNn7uQ4bxdPmQ9QtOEAlbrT9Eg=";
   };
 
   pythonRelaxDeps = true;
@@ -28,6 +28,7 @@ python3.pkgs.buildPythonApplication rec {
     azure-mgmt-applicationinsights
     azure-mgmt-authorization
     azure-mgmt-compute
+    azure-mgmt-containerregistry
     azure-mgmt-containerservice
     azure-mgmt-cosmosdb
     azure-mgmt-keyvault
