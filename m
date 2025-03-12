From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.schemdraw: 0.19 -> 0.20
Date: Wed, 12 Mar 2025 00:31:31 +0000
Message-ID: <389122.patch.2a0ee6ae0f76@nixpkgs.nixlore.dev>
In-Reply-To: <389122@nixpkgs.nixlore.dev>
References: <389122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389122/commits/2a0ee6ae0f76d55e5d78a746a28c47f0b6085ce3
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/schemdraw/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/schemdraw/default.nix b/pkgs/development/python-modules/schemdraw/default.nix
index 0bf09e59751c..63d7beec65e7 100644
--- a/pkgs/development/python-modules/schemdraw/default.nix
+++ b/pkgs/development/python-modules/schemdraw/default.nix
@@ -15,16 +15,16 @@
 
 buildPythonPackage rec {
   pname = "schemdraw";
-  version = "0.19";
+  version = "0.20";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "cdelker";
-    repo = pname;
-    rev = version;
-    hash = "sha256-vqEHcazE5DNHr0FceOWLqq+RZmMK5ovHDVjy/2wbTJU=";
+    repo = "schemdraw";
+    tag = version;
+    hash = "sha256-mt1XTrUH570zrJpCFo0jORAE/jo7H2T7sKpIskYw8bk=";
   };
 
   build-system = [ setuptools ];
