From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.alarmdecoder: 1.13.11 -> 1.13.12
Date: Mon, 24 Feb 2025 23:02:49 +0000
Message-ID: <384886.patch.26da64d5f358@nixpkgs.nixlore.dev>
In-Reply-To: <384886@nixpkgs.nixlore.dev>
References: <384886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384886/commits/26da64d5f358bb25491c5c0cadda435ee4ba9a82
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nutechsoftware/alarmdecoder/compare/1.13.11...1.13.12
---
 pkgs/development/python-modules/alarmdecoder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alarmdecoder/default.nix b/pkgs/development/python-modules/alarmdecoder/default.nix
index 4109ce7d1d9f..185843b7db50 100644
--- a/pkgs/development/python-modules/alarmdecoder/default.nix
+++ b/pkgs/development/python-modules/alarmdecoder/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "alarmdecoder";
-  version = "1.13.11";
+  version = "1.13.12";
   format = "setuptools";
   disabled = pythonOlder "3.6";
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "nutechsoftware";
     repo = "alarmdecoder";
     rev = version;
-    hash = "sha256-q2s+wngDKtWm5mxGHNAc63Ed6tiQD9gLHVoQZNWFB0w=";
+    hash = "sha256-d9xNXPhFX2TUjnzZlhvqq/YASITBn6lMVTzqi+TPNjI=";
   };
 
   postPatch = ''
