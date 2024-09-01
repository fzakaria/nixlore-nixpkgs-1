From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] awscli: 1.33.13 -> 1.34.10
Date: Sun, 01 Sep 2024 15:19:19 +0000
Message-ID: <338831.patch.a236206b0872@nixpkgs.nixlore.dev>
In-Reply-To: <338831@nixpkgs.nixlore.dev>
References: <338831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338831/commits/a236206b08721bdd2ca172387a2512bb826ba665
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/aws/aws-cli/compare/1.33.13...1.34.10
---
 pkgs/tools/admin/awscli/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/admin/awscli/default.nix b/pkgs/tools/admin/awscli/default.nix
index d7fc15a173cf..ce45dcfcf5a1 100644
--- a/pkgs/tools/admin/awscli/default.nix
+++ b/pkgs/tools/admin/awscli/default.nix
@@ -12,13 +12,13 @@ let
   self = python3.pkgs.buildPythonApplication rec {
     pname = "awscli";
     # N.B: if you change this, change botocore and boto3 to a matching version too
-    # check e.g. https://github.com/aws/aws-cli/blob/1.33.21/setup.py
-    version = "1.33.13";
+    # check e.g. https://github.com/aws/aws-cli/blob/1.34.10/setup.py
+    version = "1.34.10";
     pyproject = true;
 
     src = fetchPypi {
       inherit pname version;
-      hash = "sha256-utRALEoP+CWlmkPnbgByFSSX9Nr39iyTdv5uABT6Kps=";
+      hash = "sha256-afq8Dn6LNcAeHnhcz9hDzsPbRZg/UI+SmPZax2oCo9o=";
     };
 
     pythonRelaxDeps = [
