From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python313Packages.ulid-transform: 1.2.0 -> 1.2.1
Date: Tue, 04 Mar 2025 01:46:22 +0000
Message-ID: <386892.patch.6c3a56bbb4f3@nixpkgs.nixlore.dev>
In-Reply-To: <386892@nixpkgs.nixlore.dev>
References: <386892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386892/commits/6c3a56bbb4f3c002714f57b0de501f02375af31d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/bdraco/ulid-transform/blob/v1.2.1/CHANGELOG.md
---
 pkgs/development/python-modules/ulid-transform/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ulid-transform/default.nix b/pkgs/development/python-modules/ulid-transform/default.nix
index a776a9e1b27b..1f412bdefd1f 100644
--- a/pkgs/development/python-modules/ulid-transform/default.nix
+++ b/pkgs/development/python-modules/ulid-transform/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "ulid-transform";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = "ulid-transform";
     tag = "v${version}";
-    hash = "sha256-+P5sd3FSk9SYmeHkatB88EE+/1vktyiJJeaecbBkBhI=";
+    hash = "sha256-Rg9es24nsHy+y7uV0da120n1FDGJ9buSRi94L23H59c=";
   };
 
   build-system = [
