From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.azure-mgmt-security: fix pyproject typo
Date: Wed, 02 Jul 2025 02:09:59 +0000
Message-ID: <421668.patch.b4a03bd09956@nixpkgs.nixlore.dev>
In-Reply-To: <421668@nixpkgs.nixlore.dev>
References: <421668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421668/commits/b4a03bd09956463cc2edd22bbb6f95b0b6334c45
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/azure-mgmt-security/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/azure-mgmt-security/default.nix b/pkgs/development/python-modules/azure-mgmt-security/default.nix
index d28b485bfca5..c74e8388e690 100644
--- a/pkgs/development/python-modules/azure-mgmt-security/default.nix
+++ b/pkgs/development/python-modules/azure-mgmt-security/default.nix
@@ -12,7 +12,7 @@
 buildPythonPackage rec {
   pname = "azure-mgmt-security";
   version = "7.0.0";
-  fpyproject = true;
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
