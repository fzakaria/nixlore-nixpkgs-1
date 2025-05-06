From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.puremagic: 1.28 -> 1.29
Date: Tue, 06 May 2025 22:57:42 +0000
Message-ID: <404778.patch.773fb482ad6d@nixpkgs.nixlore.dev>
In-Reply-To: <404778@nixpkgs.nixlore.dev>
References: <404778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404778/commits/773fb482ad6d1a52bab687e385675b4d3970ed7a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cdgriffith/puremagic/compare/refs/tags/1.28...refs/tags/1.29

Changelog: https://github.com/cdgriffith/puremagic/blob/1.29/CHANGELOG.md
---
 pkgs/development/python-modules/puremagic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/puremagic/default.nix b/pkgs/development/python-modules/puremagic/default.nix
index accf500a91fa..ab84cdd362e6 100644
--- a/pkgs/development/python-modules/puremagic/default.nix
+++ b/pkgs/development/python-modules/puremagic/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "puremagic";
-  version = "1.28";
+  version = "1.29";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "cdgriffith";
     repo = "puremagic";
     tag = version;
-    hash = "sha256-a7jRQUSbH3E6eJiXNKr4ikdSXRZ6+/csl/EMiKXMzmk=";
+    hash = "sha256-zWLCs7rjMtuS9asQfW9fL48kwIYVt0nlMSbkN37yTmo=";
   };
 
   build-system = [ setuptools ];
