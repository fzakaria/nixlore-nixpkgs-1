From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pytensor: 3.3.8 -> 3.4.1
Date: Tue, 08 Dec 2026 09:42:24 +0000
Message-ID: <599144.patch.5c76184e04d3@nixpkgs.nixlore.dev>
In-Reply-To: <599144@nixpkgs.nixlore.dev>
References: <599144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599144/commits/5c76184e04d3ba54c96461d0ba87fc8665fc6caf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pytensor/compare/rel-3.3.8...rel-3.4.1

Changelog: https://github.com/pymc-devs/pytensor/releases/tag/rel-3.4.1
---
 pkgs/development/python-modules/pytensor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 0195a01abd7d..652d85a56b6d 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -34,7 +34,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytensor";
-  version = "3.3.8";
+  version = "3.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -44,7 +44,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${finalAttrs.src.tag})"/' $out/pytensor/_version.py
     '';
-    hash = "sha256-gAFBjNcKQkKnAwqnNWILgKU7PvXmb6tOQQ/eKN7OuSE=";
+    hash = "sha256-I9JcZNlwtq5enWbWmkbMbYfzmM9kqaJscaOkqn6l070=";
   };
 
   build-system = [
