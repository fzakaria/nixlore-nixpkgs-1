From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.nice-go: 0.3.10 -> 1.0.0
Date: Sat, 14 Dec 2024 14:41:54 +0000
Message-ID: <365196.patch.ea3ad03006b3@nixpkgs.nixlore.dev>
In-Reply-To: <365196@nixpkgs.nixlore.dev>
References: <365196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365196/commits/ea3ad03006b3c597c14103cd242d8d5ba959aac8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/IceBotYT/nice-go/compare/refs/tags/0.3.10...1.0.0

Changelog: https://github.com/IceBotYT/nice-go/blob/refs/tags/1.0.0/CHANGELOG.md
---
 pkgs/development/python-modules/nice-go/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nice-go/default.nix b/pkgs/development/python-modules/nice-go/default.nix
index 6e80edf9ba4d..31a9a48c35f9 100644
--- a/pkgs/development/python-modules/nice-go/default.nix
+++ b/pkgs/development/python-modules/nice-go/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "nice-go";
-  version = "0.3.10";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "IceBotYT";
     repo = "nice-go";
     rev = "refs/tags/${version}";
-    hash = "sha256-LPH6U0D/JSi8zASlirfkNgfWOh/ArPHoccniNjy2hJc=";
+    hash = "sha256-u4AhFYhRYwcAGUrXhUgP+SgR0aoric864qSyWhc7Gmo=";
   };
 
   build-system = [ poetry-core ];
