From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/14] python312Packages.jupyter-book: 1.0.3 -> 2.0.0a0
Date: Thu, 05 Dec 2024 14:28:22 +0000
Message-ID: <362093.patch.1572e1ffbab3@nixpkgs.nixlore.dev>
In-Reply-To: <362093@nixpkgs.nixlore.dev>
References: <362093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362093/commits/1572e1ffbab397b23be12d335f7905547d02e9c9
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyter-book/jupyter-book/compare/refs/tags/v1.0.3...v2.0.0a0

Changelog: https://github.com/jupyter-book/jupyter-book/blob/refs/tags/v2.0.0a0/CHANGELOG.md
---
 pkgs/development/python-modules/jupyter-book/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-book/default.nix b/pkgs/development/python-modules/jupyter-book/default.nix
index c787e16c5cdf..75ac4409bc24 100644
--- a/pkgs/development/python-modules/jupyter-book/default.nix
+++ b/pkgs/development/python-modules/jupyter-book/default.nix
@@ -38,7 +38,7 @@
 
 buildPythonPackage rec {
   pname = "jupyter-book";
-  version = "1.0.3";
+  version = "2.0.0a0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     owner = "jupyter-book";
     repo = "jupyter-book";
     rev = "refs/tags/v${version}";
-    hash = "sha256-MBSf2/+4+efWHJ530jdezeh5OLTtUZlAEOl5SqoWOuE=";
+    hash = "sha256-VEiWkngXZhqlUjvx349XxXQi31FYRpauOw+y0nOmC+w=";
   };
 
   build-system = [ flit-core ];
