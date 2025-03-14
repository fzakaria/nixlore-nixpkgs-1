From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.stupidartnet: 1.5.0 -> 1.6.0
Date: Fri, 14 Mar 2025 19:53:45 +0000
Message-ID: <389921.patch.bfd29dc58857@nixpkgs.nixlore.dev>
In-Reply-To: <389921@nixpkgs.nixlore.dev>
References: <389921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389921/commits/bfd29dc5885763c64c32a18b1c7edb596a99c900
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cpvalente/stupidArtnet/compare/refs/tags/1.5.0...1.6.0

Changelog: https://github.com/cpvalente/stupidArtnet/releases/tag/1.6.0
---
 pkgs/development/python-modules/stupidartnet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/stupidartnet/default.nix b/pkgs/development/python-modules/stupidartnet/default.nix
index 281601164f7b..94681cb10810 100644
--- a/pkgs/development/python-modules/stupidartnet/default.nix
+++ b/pkgs/development/python-modules/stupidartnet/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "stupidartnet";
-  version = "1.5.0";
+  version = "1.6.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "cpvalente";
     repo = "stupidArtnet";
     tag = version;
-    hash = "sha256-6vEzInt1ofVVjTZAOH0Zw3BdwpX//1ZWwJqWPP5fIC8=";
+    hash = "sha256-prLIQn1vFp0Q8FR2WBaU1tr6eKJpEY1ul4ldd4c35ls=";
   };
 
   nativeBuildInputs = [ setuptools ];
