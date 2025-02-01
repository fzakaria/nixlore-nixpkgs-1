From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.python-kasa: 0.9.1 -> 0.10.0
Date: Sat, 01 Feb 2025 20:02:37 +0000
Message-ID: <378624.patch.1ac8622d9b3e@nixpkgs.nixlore.dev>
In-Reply-To: <378624@nixpkgs.nixlore.dev>
References: <378624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378624/commits/1ac8622d9b3e55a6d12d33a40e4b5cab44049dc4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-kasa/python-kasa/compare/refs/tags/0.9.1...0.10.0

Changelog: https://github.com/python-kasa/python-kasa/blob/0.10.0/CHANGELOG.md
---
 pkgs/development/python-modules/python-kasa/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-kasa/default.nix b/pkgs/development/python-modules/python-kasa/default.nix
index 0e66efe2c02a..ac781fc7b194 100644
--- a/pkgs/development/python-modules/python-kasa/default.nix
+++ b/pkgs/development/python-modules/python-kasa/default.nix
@@ -23,7 +23,7 @@
 
 buildPythonPackage rec {
   pname = "python-kasa";
-  version = "0.9.1";
+  version = "0.10.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     owner = "python-kasa";
     repo = "python-kasa";
     tag = version;
-    hash = "sha256-9y0M2CYG7tFdT9nAcQLhgvTKeaxoFHAVihM2Rj+0N34=";
+    hash = "sha256-poW8CN8Ewc86mJ9YfhU8E2DEIz/GdqTdMS0QQ3YZQ4o=";
   };
 
   build-system = [ hatchling ];
