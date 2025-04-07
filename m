From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python312Packages.cfn-lint: 1.18.1 -> 1.32.1
Date: Mon, 07 Apr 2025 23:38:47 +0000
Message-ID: <396943.patch.12dd591db7b7@nixpkgs.nixlore.dev>
In-Reply-To: <396943@nixpkgs.nixlore.dev>
References: <396943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396943/commits/12dd591db7b784c44cd4df06dddb6eb6fa68a6b4
X-GitHub-Login: b0lle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws-cloudformation/cfn-lint/compare/refs/tags/v1.18.1...v1.32.1

Changelog: https://github.com/aws-cloudformation/cfn-lint/blob/v1.32.1/CHANGELOG.md
---
 pkgs/development/python-modules/cfn-lint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index 89e01275a203..e9c862242d47 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "cfn-lint";
-  version = "1.18.1";
+  version = "1.32.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "aws-cloudformation";
     repo = "cfn-lint";
     tag = "v${version}";
-    hash = "sha256-e06ytX1scIsmw/SezIVVnGn0day1l6kQ/wb05E8O7h0=";
+    hash = "sha256-s0CYQ6r3rA1PEiZ9LLFL3RC2PdfCgZHTqQ9nZUi1m+Q=";
   };
 
   build-system = [ setuptools ];
