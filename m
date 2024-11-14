From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.aocd-example-parser: unstable-2023-12-17 -> 2023.12.20
Date: Thu, 14 Nov 2024 08:46:00 +0000
Message-ID: <355860.patch.8e7d95b52dab@nixpkgs.nixlore.dev>
In-Reply-To: <355860@nixpkgs.nixlore.dev>
References: <355860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355860/commits/8e7d95b52dabf9a9af9f238de26070e5e221ac8f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/wimglenn/aocd-example-parser/compare/07330183f3e43401444fe17b08d72eb6168504e1...2023.12.20
---
 pkgs/development/python-modules/aocd-example-parser/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/aocd-example-parser/default.nix b/pkgs/development/python-modules/aocd-example-parser/default.nix
index de56bb7f0698..a78e66980bcd 100644
--- a/pkgs/development/python-modules/aocd-example-parser/default.nix
+++ b/pkgs/development/python-modules/aocd-example-parser/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "aocd-example-parser";
-  version = "unstable-2023-12-17";
+  version = "2023.12.20";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
