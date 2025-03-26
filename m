From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.oras: 0.2.25 -> 0.2.27
Date: Wed, 26 Mar 2025 05:15:15 +0000
Message-ID: <393300.patch.a2765a9fdae0@nixpkgs.nixlore.dev>
In-Reply-To: <393300@nixpkgs.nixlore.dev>
References: <393300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393300/commits/a2765a9fdae0054e9d49596b70ca38e1d807c44c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oras-project/oras-py/compare/refs/tags/0.2.25...0.2.27

Changelog: https://github.com/oras-project/oras-py/blob/0.2.27/CHANGELOG.md
---
 pkgs/development/python-modules/oras/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/oras/default.nix b/pkgs/development/python-modules/oras/default.nix
index 55c19112088d..b2fa82d231cd 100644
--- a/pkgs/development/python-modules/oras/default.nix
+++ b/pkgs/development/python-modules/oras/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "oras";
-  version = "0.2.25";
+  version = "0.2.27";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "oras-project";
     repo = "oras-py";
     tag = version;
-    hash = "sha256-o9PSd5vZ5qllL73WPSlSaLA5QmKKLshGgfidiM4h+5g=";
+    hash = "sha256-ysbjLiGRRYGqYUS+jlY0DDzzTXUZYu+/dajHv2O0V9o=";
   };
 
   build-system = [ setuptools ];
