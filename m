From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.nice-go: 1.0.0 -> 1.0.1
Date: Fri, 31 Jan 2025 00:50:08 +0000
Message-ID: <378169.patch.1f79d4f5c9b5@nixpkgs.nixlore.dev>
In-Reply-To: <378169@nixpkgs.nixlore.dev>
References: <378169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378169/commits/1f79d4f5c9b5ff31c71b17e7f329901a310a9771
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/IceBotYT/nice-go/compare/refs/tags/1.0.0...1.0.1

Changelog: https://github.com/IceBotYT/nice-go/blob/1.0.1/CHANGELOG.md
---
 pkgs/development/python-modules/nice-go/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nice-go/default.nix b/pkgs/development/python-modules/nice-go/default.nix
index 9d70d035bc65..7412237b72d2 100644
--- a/pkgs/development/python-modules/nice-go/default.nix
+++ b/pkgs/development/python-modules/nice-go/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "nice-go";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "IceBotYT";
     repo = "nice-go";
     tag = version;
-    hash = "sha256-u4AhFYhRYwcAGUrXhUgP+SgR0aoric864qSyWhc7Gmo=";
+    hash = "sha256-8hm2kB1axv2oqMLSKmquFLe7jsTFO+HYnCz5vL4ve/A=";
   };
 
   build-system = [ poetry-core ];
