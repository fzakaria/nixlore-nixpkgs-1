From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: 3.16.11 -> 4.3.7
Date: Tue, 24 Sep 2024 20:10:49 +0000
Message-ID: <344293.patch.a339f4631c52@nixpkgs.nixlore.dev>
In-Reply-To: <344293@nixpkgs.nixlore.dev>
References: <344293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344293/commits/a339f4631c527b4cc8c57b5c3d5fab6c41611849
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/prowler-cloud/prowler/releases/tag/4.3.7
---
 pkgs/by-name/pr/prowler/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index 98c1ddfd34f7..5c0b1dca351f 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "prowler";
-  version = "3.16.11";
+  version = "4.3.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "prowler-cloud";
     repo = "prowler";
     rev = "refs/tags/${version}";
-    hash = "sha256-cBqPD5lOhaMXh4OKo7+mERU3YjRU1NiRzSbnKFR6+1I=";
+    hash = "sha256-hzkG0cHNR1t2/8OflRvF44rCl4UeMTq1Vw8sRdcl/WE=";
   };
 
   pythonRelaxDeps = true;
@@ -44,13 +44,19 @@ python3.pkgs.buildPythonApplication rec {
     boto3
     botocore
     colorama
+    dash
+    dash-bootstrap-components
     detect-secrets
     google-api-python-client
     google-auth-httplib2
     jsonschema
+    kubernetes
     msgraph-sdk
     msrestazure
-    pydantic_1
+    numpy
+    pandas
+    py-ocsf-models
+    pydantic
     pytz
     schema
     shodan
