From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.scikits-odes-core: 3.1.0 -> 3.1.1
Date: Wed, 22 Jan 2025 11:44:01 +0000
Message-ID: <375797.patch.ae7b8d7f1161@nixpkgs.nixlore.dev>
In-Reply-To: <375797@nixpkgs.nixlore.dev>
References: <375797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375797/commits/ae7b8d7f11614f5354da63d5b1a4310bc8c1d789
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/scikits-odes-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/scikits-odes-core/default.nix b/pkgs/development/python-modules/scikits-odes-core/default.nix
index 2ad7ba3ff35e..12ce83ef0ff2 100644
--- a/pkgs/development/python-modules/scikits-odes-core/default.nix
+++ b/pkgs/development/python-modules/scikits-odes-core/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "scikits-odes-core";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bmcage";
     repo = "odes";
     tag = "v${version}";
-    hash = "sha256-wOdqRzj45piT9P+qA0xXBCnOZ9Xh+Waej2t51mDcilc=";
+    hash = "sha256-lqkPCVMQIVpZrkNUhYhAlFU71eUAaWwN8v66L7Rz91U=";
   };
 
   sourceRoot = "${src.name}/packages/scikits-odes-core";
