From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aiosteamist: 1.0.0 -> 1.0.1
Date: Wed, 05 Feb 2025 08:28:30 +0000
Message-ID: <379535.patch.04ebe31551f1@nixpkgs.nixlore.dev>
In-Reply-To: <379535@nixpkgs.nixlore.dev>
References: <379535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379535/commits/04ebe31551f1e1859b578cfac16b28ecc1e82354
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bdraco/aiosteamist/compare/refs/tags/v1.0.0...v1.0.1

Changelog: https://github.com/bdraco/aiosteamist/releases/tag/v1.0.1
---
 pkgs/development/python-modules/aiosteamist/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiosteamist/default.nix b/pkgs/development/python-modules/aiosteamist/default.nix
index 161042ababec..3ab9437204ca 100644
--- a/pkgs/development/python-modules/aiosteamist/default.nix
+++ b/pkgs/development/python-modules/aiosteamist/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "aiosteamist";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "bdraco";
     repo = "aiosteamist";
     tag = "v${version}";
-    hash = "sha256-vqCcQDUMFFhIOoiER5TMOxJPY7HYFS4K1fuu/1IqP44=";
+    hash = "sha256-e7Nt/o2A1qn2nSpWv6ZsZHn/WpcXKzol+f+JNJaSb4w=";
   };
 
   postPatch = ''
