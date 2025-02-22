From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.whoisdomain: 1.20240129.1 -> 1.20250220.2
Date: Sat, 22 Feb 2025 20:32:43 +0000
Message-ID: <384335.patch.78b40a03d06e@nixpkgs.nixlore.dev>
In-Reply-To: <384335@nixpkgs.nixlore.dev>
References: <384335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384335/commits/78b40a03d06e68a75f15401832fa65045b0c552d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mboot-github/WhoisDomain/compare/refs/tags/1.20240129.1...1.20250220.2

Changelog: https://github.com/mboot-github/WhoisDomain/releases/tag/1.20250220.2
---
 pkgs/development/python-modules/whoisdomain/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/whoisdomain/default.nix b/pkgs/development/python-modules/whoisdomain/default.nix
index 8ef31ccd149e..1ee3beca0fc0 100644
--- a/pkgs/development/python-modules/whoisdomain/default.nix
+++ b/pkgs/development/python-modules/whoisdomain/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage rec {
   pname = "whoisdomain";
-  version = "1.20240129.1";
+  version = "1.20250220.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     owner = "mboot-github";
     repo = "WhoisDomain";
     tag = version;
-    hash = "sha256-nRj/WkYjMZuQoYF+QFIHABlek4DxvvEnOTeFYLHYvZc=";
+    hash = "sha256-/f5zV0vgjOIIux4e0mXeFSfY8cNpfGkfeCs3djla2zM=";
   };
 
   nativeBuildInputs = [ hatchling ];
