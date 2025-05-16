From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.grep-ast: 0.8.1 -> 0.9.0
Date: Fri, 16 May 2025 04:32:04 +0000
Message-ID: <407524.patch.e5e0cfbb6d7b@nixpkgs.nixlore.dev>
In-Reply-To: <407524@nixpkgs.nixlore.dev>
References: <407524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407524/commits/e5e0cfbb6d7ba148e597fc4a89c1d6ba8c496166
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/grep-ast/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/grep-ast/default.nix b/pkgs/development/python-modules/grep-ast/default.nix
index 7e71fb18a785..b5221ed7d2f3 100644
--- a/pkgs/development/python-modules/grep-ast/default.nix
+++ b/pkgs/development/python-modules/grep-ast/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage rec {
   pname = "grep-ast";
-  version = "0.8.1";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "grep_ast";
-    hash = "sha256-j68oX0QEKvR9xqRfHh+AKYZgSFY9dYpxmwU5ytJkGH8=";
+    hash = "sha256-YgokKkST5nITONHJpsI0rmUfh3T0kkptz5D2hl1LLuM=";
   };
 
   build-system = [ setuptools ];
