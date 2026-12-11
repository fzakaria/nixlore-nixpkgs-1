From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.psptool: fix pythonImportsCheck attribute
Date: Fri, 11 Dec 2026 22:51:42 +0000
Message-ID: <601070.patch.89102b09de0a@nixpkgs.nixlore.dev>
In-Reply-To: <601070@nixpkgs.nixlore.dev>
References: <601070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601070/commits/89102b09de0af79d5ce40c5549733a070bbc0321
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psptool/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/psptool/default.nix b/pkgs/development/python-modules/psptool/default.nix
index 889dd6d6333a..d9e5ce07f848 100644
--- a/pkgs/development/python-modules/psptool/default.nix
+++ b/pkgs/development/python-modules/psptool/default.nix
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     prettytable
   ];
 
-  pythonImportChecks = [ "psptool.PSPTool" ];
+  pythonImportsCheck = [ "psptool" ];
 
   nativeCheckInputs = [
     pytestCheckHook
