From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python312Packages.aws-sam-translator: 1.91.0 -> 1.95.0
Date: Mon, 07 Apr 2025 23:38:46 +0000
Message-ID: <396943.patch.be5f4f88eed8@nixpkgs.nixlore.dev>
In-Reply-To: <396943@nixpkgs.nixlore.dev>
References: <396943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396943/commits/be5f4f88eed89cba758afb0d7c389b41cd81e49a
X-GitHub-Login: b0lle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/serverless-application-model/compare/refs/tags/v1.91.0...v1.95.0

Changelog: https://github.com/aws/serverless-application-model/releases/tag/v1.95.0
---
 .../development/python-modules/aws-sam-translator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index 039ee2539680..87a7c2a24db5 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "aws-sam-translator";
-  version = "1.91.0";
+  version = "1.95.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "aws";
     repo = "serverless-application-model";
     tag = "v${version}";
-    hash = "sha256-jcRpn9STkfg1xTwYzkpoYyuG0Hrv0XnbW1h6+SxzEjA=";
+    hash = "sha256-Gz2lU/8QtcU02JYWsz3l9EqJajusr3h2LiTtFdwNc1k=";
   };
 
   postPatch = ''
