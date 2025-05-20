From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsebcli: 3.23.3 -> 3.24
Date: Tue, 20 May 2025 07:34:48 +0000
Message-ID: <408981.patch.7244cb9d1c05@nixpkgs.nixlore.dev>
In-Reply-To: <408981@nixpkgs.nixlore.dev>
References: <408981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408981/commits/7244cb9d1c05587a0e5982ce139c750316fc6b0f
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

diff: https://github.com/aws/aws-elastic-beanstalk-cli/compare/3.23.3...3.24
---
 pkgs/by-name/aw/awsebcli/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awsebcli/package.nix b/pkgs/by-name/aw/awsebcli/package.nix
index efdbfd342a7d..f74292beb65b 100644
--- a/pkgs/by-name/aw/awsebcli/package.nix
+++ b/pkgs/by-name/aw/awsebcli/package.nix
@@ -25,14 +25,14 @@ in
 
 python.pkgs.buildPythonApplication rec {
   pname = "awsebcli";
-  version = "3.23.3";
+  version = "3.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-elastic-beanstalk-cli";
     tag = version;
-    hash = "sha256-Jaj90NRCwaxRQQlB4s4Us+liYiNohpwRsHuvKM5WmbU=";
+    hash = "sha256-i1CcOlrrtizvQMXKoj5xQYlmaTB8JWb4X5S+EcnQXps=";
   };
 
   pythonRelaxDeps = [
@@ -50,6 +50,7 @@ python.pkgs.buildPythonApplication rec {
     botocore
     cement
     colorama
+    fabric
     pathspec
     pyyaml
     future
