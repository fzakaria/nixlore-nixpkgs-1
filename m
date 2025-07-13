From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awsebcli: 3.24.1 -> 3.25
Date: Sun, 13 Jul 2025 20:35:06 +0000
Message-ID: <424910.patch.d1b26d63d99d@nixpkgs.nixlore.dev>
In-Reply-To: <424910@nixpkgs.nixlore.dev>
References: <424910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424910/commits/d1b26d63d99d277760481190a5deb4b7b56ce098
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

release: https://github.com/aws/aws-elastic-beanstalk-cli/releases/tag/3.25
(cherry picked from commit 4b8e4ea3972f04ea57effb5d6440e17fe85fb7e6)
---
 pkgs/by-name/aw/awsebcli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/aw/awsebcli/package.nix b/pkgs/by-name/aw/awsebcli/package.nix
index 0a3ae66ed8d5..331c9a8a5a0b 100644
--- a/pkgs/by-name/aw/awsebcli/package.nix
+++ b/pkgs/by-name/aw/awsebcli/package.nix
@@ -25,14 +25,14 @@ in
 
 python.pkgs.buildPythonApplication rec {
   pname = "awsebcli";
-  version = "3.24.1";
+  version = "3.25";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "aws-elastic-beanstalk-cli";
     tag = version;
-    hash = "sha256-t6dqiC9zY3Apcc4F/x5c/QhsNKGBZxIY20a50wCEER8=";
+    hash = "sha256-RqUVG4aIZDAVuKcT41ODKkyEidmschcFaY24P1CjosU=";
   };
 
   pythonRelaxDeps = [
