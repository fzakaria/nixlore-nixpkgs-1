From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.prosemirror: nixfmt
Date: Wed, 04 Dec 2024 06:30:35 +0000
Message-ID: <361675.patch.7d23946c1423@nixpkgs.nixlore.dev>
In-Reply-To: <361675@nixpkgs.nixlore.dev>
References: <361675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361675/commits/7d23946c14235d2ae91ceadcc32e1e258f0fc965
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prosemirror/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/prosemirror/default.nix b/pkgs/development/python-modules/prosemirror/default.nix
index c18ea1521b9b..511ff68767c6 100644
--- a/pkgs/development/python-modules/prosemirror/default.nix
+++ b/pkgs/development/python-modules/prosemirror/default.nix
@@ -27,9 +27,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "prosemirror" ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
     description = "Python implementation of core ProseMirror modules for collaborative editing";
