From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prowler: update dependencies
Date: Sun, 27 Oct 2024 07:37:45 +0000
Message-ID: <351590.patch.635e6b428593@nixpkgs.nixlore.dev>
In-Reply-To: <351590@nixpkgs.nixlore.dev>
References: <351590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351590/commits/635e6b428593e303df30ef5c013d9a8d126cf831
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prowler/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/prowler/package.nix b/pkgs/by-name/pr/prowler/package.nix
index de0cfe6a2614..b24b00a53467 100644
--- a/pkgs/by-name/pr/prowler/package.nix
+++ b/pkgs/by-name/pr/prowler/package.nix
@@ -45,6 +45,7 @@ python3.pkgs.buildPythonApplication rec {
     boto3
     botocore
     colorama
+    cryptography
     dash
     dash-bootstrap-components
     detect-secrets
@@ -52,12 +53,13 @@ python3.pkgs.buildPythonApplication rec {
     google-auth-httplib2
     jsonschema
     kubernetes
+    microsoft-kiota-abstractions
     msgraph-sdk
-    msrestazure
     numpy
     pandas
     py-ocsf-models
     pydantic
+    python-dateutil
     pytz
     schema
     shodan
