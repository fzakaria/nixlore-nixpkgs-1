From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cfn-lint: 1.18.1 -> 1.19.0
Date: Sat, 16 Nov 2024 11:12:16 +0000
Message-ID: <356442.patch.ac293ed7a733@nixpkgs.nixlore.dev>
In-Reply-To: <356442@nixpkgs.nixlore.dev>
References: <356442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356442/commits/ac293ed7a733635b0e8228df9f769f0dbd3f8ce5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws-cloudformation/cfn-lint/compare/refs/tags/v1.18.1...v1.19.0

Changelog: https://github.com/aws-cloudformation/cfn-lint/blob/v1.19.0/CHANGELOG.md
---
 pkgs/development/python-modules/cfn-lint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index dad77f086a45..e91befa5691f 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "cfn-lint";
-  version = "1.18.1";
+  version = "1.19.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "aws-cloudformation";
     repo = "cfn-lint";
     rev = "refs/tags/v${version}";
-    hash = "sha256-e06ytX1scIsmw/SezIVVnGn0day1l6kQ/wb05E8O7h0=";
+    hash = "sha256-7l797uJUSoLYXQT/RfV5xkI0q9QvtGhw5olYLfG5k1A=";
   };
 
   build-system = [ setuptools ];
