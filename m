From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cmaes: 0.11.0 -> 0.11.1
Date: Sat, 17 Aug 2024 19:28:55 +0000
Message-ID: <335443.patch.6efed4036bd6@nixpkgs.nixlore.dev>
In-Reply-To: <335443@nixpkgs.nixlore.dev>
References: <335443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335443/commits/6efed4036bd621fe4142fb9436393f1ad8159aab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cmaes/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cmaes/default.nix b/pkgs/development/python-modules/cmaes/default.nix
index 3ba69af21618..6a0f96d469e5 100644
--- a/pkgs/development/python-modules/cmaes/default.nix
+++ b/pkgs/development/python-modules/cmaes/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "cmaes";
-  version = "0.11.0";
+  version = "0.11.1";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "CyberAgentAILab";
     repo = "cmaes";
     rev = "refs/tags/v${version}";
-    hash = "sha256-YuoJUo+bMMHkB9LH6mX3iw06NT8xFeu9LJvX94vfLc4=";
+    hash = "sha256-u2CgU9n8N9AMxfMBbDbnYzBMdl/IGOLTxOeh8RlnB/Y=";
   };
 
   nativeBuildInputs = [ setuptools ];
