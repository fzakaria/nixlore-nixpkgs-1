From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.prosemirror: add changelog
Date: Wed, 04 Dec 2024 06:30:34 +0000
Message-ID: <361675.patch.3c999ebf694f@nixpkgs.nixlore.dev>
In-Reply-To: <361675@nixpkgs.nixlore.dev>
References: <361675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361675/commits/3c999ebf694f3b5d7571b60efd2445a6f7cd900a
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/prosemirror/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/prosemirror/default.nix b/pkgs/development/python-modules/prosemirror/default.nix
index e556b8249b87..c18ea1521b9b 100644
--- a/pkgs/development/python-modules/prosemirror/default.nix
+++ b/pkgs/development/python-modules/prosemirror/default.nix
@@ -34,6 +34,7 @@ buildPythonPackage rec {
   meta = {
     description = "Python implementation of core ProseMirror modules for collaborative editing";
     homepage = "https://pypi.org/project/prosemirror";
+    changelog = "https://github.com/fellowapp/prosemirror-py/releases/tag/v${version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ onny ];
   };
