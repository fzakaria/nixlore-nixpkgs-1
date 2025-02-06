From: "Anthony Cicchetti" <anthonycicc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cfn-lint: 1.22.5 -> 1.24.0
Date: Thu, 06 Feb 2025 13:22:59 +0000
Message-ID: <379835.patch.8a2bf019ed80@nixpkgs.nixlore.dev>
In-Reply-To: <379835@nixpkgs.nixlore.dev>
References: <379835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379835/commits/8a2bf019ed8027caee18d39a3e31d4f17e821013
X-GitHub-Login: anthonycicc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cfn-lint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index 6fe93f7eec16..0dca17df15a4 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "cfn-lint";
-  version = "1.22.5";
+  version = "1.24.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "aws-cloudformation";
     repo = "cfn-lint";
     tag = "v${version}";
-    hash = "sha256-OkgnwZwcRzwYmBq8yCR89iTB3vm0BHWPMTszrr1tYLU=";
+    hash = "sha256-YHdN4IVpdVMzrQ5eqf5o/J5ZO4CfRETzuXxrvGfpmx0=";
   };
 
   build-system = [ setuptools ];
