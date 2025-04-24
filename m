From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.githubkit: 0.12.10 -> 0.12.11
Date: Thu, 24 Apr 2025 09:30:44 +0000
Message-ID: <401371.patch.9d972ef4da7b@nixpkgs.nixlore.dev>
In-Reply-To: <401371@nixpkgs.nixlore.dev>
References: <401371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401371/commits/9d972ef4da7b92f12704be7908491da14f6ae2f8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yanyongyu/githubkit/compare/refs/tags/v0.12.10...refs/tags/v0.12.11

Changelog: https://github.com/yanyongyu/githubkit/releases/tag/v0.12.11
---
 pkgs/development/python-modules/githubkit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/githubkit/default.nix b/pkgs/development/python-modules/githubkit/default.nix
index 2e8af7a2d2de..73f8d84fc8d4 100644
--- a/pkgs/development/python-modules/githubkit/default.nix
+++ b/pkgs/development/python-modules/githubkit/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "githubkit";
-  version = "0.12.10";
+  version = "0.12.11";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -26,7 +26,7 @@ buildPythonPackage rec {
     owner = "yanyongyu";
     repo = "githubkit";
     tag = "v${version}";
-    hash = "sha256-nxJlC3+mHeUApqj1U5Qe3Q937BWD61U9fSXFfg4QNmA=";
+    hash = "sha256-uCOxLr60ePeEdsWpXKhYwzzZaj8mwiQMWwprNm9i1DE=";
   };
 
   pythonRelaxDeps = [ "hishel" ];
