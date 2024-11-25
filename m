From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.eliot: 1.15.0 -> 1.16.0
Date: Mon, 25 Nov 2024 12:27:23 +0000
Message-ID: <358979.patch.3e1f2bc01606@nixpkgs.nixlore.dev>
In-Reply-To: <358979@nixpkgs.nixlore.dev>
References: <358979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358979/commits/3e1f2bc01606d72b93956a87fc50f603b6f467f6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/itamarst/eliot/compare/refs/tags/1.15.0...1.16.0

Changelog: https://github.com/itamarst/eliot/blob/1.16.0/docs/source/news.rst
---
 pkgs/development/python-modules/eliot/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/eliot/default.nix b/pkgs/development/python-modules/eliot/default.nix
index 04cb574509c2..fedbca7e913b 100644
--- a/pkgs/development/python-modules/eliot/default.nix
+++ b/pkgs/development/python-modules/eliot/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "eliot";
-  version = "1.15.0";
+  version = "1.16.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8" || pythonAtLeast "3.13";
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     owner = "itamarst";
     repo = "eliot";
     rev = "refs/tags/${version}";
-    hash = "sha256-Ur7q7PZ5HH4ttD3b0HyBTe1B7eQ2nEWcTBR/Hjeg9yw=";
+    hash = "sha256-KqAXOMrRawzjpt5do2KdqpMMgpBtxeZ+X+th0WwBl+U=";
   };
 
   build-system = [ setuptools ];
