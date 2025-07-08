From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Tue, 08 Jul 2025 19:22:58 +0000
Message-ID: <423582.patch.b3b4cc3b697f@nixpkgs.nixlore.dev>
In-Reply-To: <423582@nixpkgs.nixlore.dev>
References: <423582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423582/commits/b3b4cc3b697f7b00338283aa71108f2d51102405
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/microsoft/lsprotocol/compare/refs/tags/2023.0.1...refs/tags/2025.0.0

Changelog: https://github.com/microsoft/lsprotocol/releases/tag/2025.0.0
---
 pkgs/development/python-modules/lsprotocol/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lsprotocol/default.nix b/pkgs/development/python-modules/lsprotocol/default.nix
index 06e85fae1e73..4cfbe1292466 100644
--- a/pkgs/development/python-modules/lsprotocol/default.nix
+++ b/pkgs/development/python-modules/lsprotocol/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "lsprotocol";
-  version = "2023.0.1";
+  version = "2025.0.0";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "microsoft";
     repo = "lsprotocol";
     tag = version;
-    hash = "sha256-PHjLKazMaT6W4Lve1xNxm6hEwqE3Lr2m5L7Q03fqb68=";
+    hash = "sha256-DrWXHMgDZSQQ6vsmorThMrUTX3UQU+DajSEOdxoXrFQ=";
   };
 
   nativeBuildInputs = [
