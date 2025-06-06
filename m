From: =?utf-8?q?Tim_H=C3=A4ring?= <tim.haering@goto.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] aws-sam-translator: 1.95.0 -> 1.98.0
Date: Fri, 06 Jun 2025 09:51:03 +0000
Message-ID: <414476.patch.1177e1a26841@nixpkgs.nixlore.dev>
In-Reply-To: <414476@nixpkgs.nixlore.dev>
References: <414476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/414476/commits/1177e1a268412d300d439c1fd1841335723972c5
X-GitHub-Login: tim-goto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/aws-sam-translator/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index 9d32314de912..ffbbb5d423de 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "aws-sam-translator";
-  version = "1.95.0";
+  version = "1.98.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     owner = "aws";
     repo = "serverless-application-model";
     tag = "v${version}";
-    hash = "sha256-Gz2lU/8QtcU02JYWsz3l9EqJajusr3h2LiTtFdwNc1k=";
+    hash = "sha256-OfWH1V+F90ukVgan+eZKo00hrOMf/6x6HqxARzFiKHI=";
   };
 
   postPatch = ''
