From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.strpdatetime: 0.3.0 -> 0.4.0
Date: Wed, 22 Jan 2025 11:44:49 +0000
Message-ID: <375797.patch.219c4118ad71@nixpkgs.nixlore.dev>
In-Reply-To: <375797@nixpkgs.nixlore.dev>
References: <375797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375797/commits/219c4118ad7182c69623696db0d2891e0dab4652
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/RhetTbull/strpdatetime/blob/v0.4.0/CHANGELOG.md
---
 pkgs/development/python-modules/strpdatetime/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/strpdatetime/default.nix b/pkgs/development/python-modules/strpdatetime/default.nix
index f7e758bd1c3f..a660acda9b8f 100644
--- a/pkgs/development/python-modules/strpdatetime/default.nix
+++ b/pkgs/development/python-modules/strpdatetime/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "strpdatetime";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "RhetTbull";
     repo = "strpdatetime";
-    rev = "v${version}";
-    hash = "sha256-eb3KJCFRkEt9KEP1gMQYuP50qXqItrexJhKvtJDHl9o=";
+    tag = "v${version}";
+    hash = "sha256-a+KUM9gQAcNg3ju+YyQXafDlADYCV6B+Wy7EBtcO3S4=";
   };
 
   build-system = [ poetry-core ];
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   meta = {
     description = "Parse strings into Python datetime objects";
     license = lib.licenses.psfl;
-    changelog = "https://github.com/RhetTbull/strpdatetime/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/RhetTbull/strpdatetime/blob/${src.tag}/CHANGELOG.md";
     homepage = "https://github.com/RhetTbull/strpdatetime";
     maintainers = with lib.maintainers; [ sigmanificient ];
   };
