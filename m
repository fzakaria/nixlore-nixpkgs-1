From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] awscli: 1.34.30 -> 1.37.11
Date: Sat, 01 Feb 2025 11:22:46 +0000
Message-ID: <378522.patch.ff299b2a1bdd@nixpkgs.nixlore.dev>
In-Reply-To: <378522@nixpkgs.nixlore.dev>
References: <378522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378522/commits/ff299b2a1bdd05ea15b91ffd9281a7bfb9e4328d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aws/aws-cli/blob/1.37.11/CHANGELOG.rst
---
 pkgs/by-name/aw/awscli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awscli/package.nix b/pkgs/by-name/aw/awscli/package.nix
index 1d5b159627e0..f5e8fce08b05 100644
--- a/pkgs/by-name/aw/awscli/package.nix
+++ b/pkgs/by-name/aw/awscli/package.nix
@@ -14,12 +14,12 @@ let
     pname = "awscli";
     # N.B: if you change this, change botocore and boto3 to a matching version too
     # check e.g. https://github.com/aws/aws-cli/blob/1.33.21/setup.py
-    version = "1.34.30";
+    version = "1.37.11";
     pyproject = true;
 
     src = fetchPypi {
       inherit pname version;
-      hash = "sha256-7RdAqXdCnS7dzkGQHJHclR2KuBbSbd+epGMQDbDlYxY=";
+      hash = "sha256-zEMZX3QBKAOHZgBilBr8KJGGwQiKpwY7gcLuDtCwdKA=";
     };
 
     pythonRelaxDeps = [
