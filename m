From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.lxml-html-clean: 0.3.1 -> 0.4.1
Date: Fri, 15 Nov 2024 14:51:34 +0000
Message-ID: <356188.patch.c2797681adf0@nixpkgs.nixlore.dev>
In-Reply-To: <356188@nixpkgs.nixlore.dev>
References: <356188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356188/commits/c2797681adf0e808ca5ad3a4838cd5425c5781f8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fedora-python/lxml_html_clean/compare/refs/tags/0.3.1...0.4.1

Changelog: https://github.com/fedora-python/lxml_html_clean/blob/0.4.1/CHANGES.rst
---
 pkgs/development/python-modules/lxml-html-clean/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxml-html-clean/default.nix b/pkgs/development/python-modules/lxml-html-clean/default.nix
index 1a5990bb8423..74d672978b6a 100644
--- a/pkgs/development/python-modules/lxml-html-clean/default.nix
+++ b/pkgs/development/python-modules/lxml-html-clean/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "lxml-html-clean";
-  version = "0.3.1";
+  version = "0.4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "fedora-python";
     repo = "lxml_html_clean";
     rev = "refs/tags/${version}";
-    hash = "sha256-LNfsqvBYxhUANiftDp6aYb5UWnP7/NvDEZcSSn+l20Q=";
+    hash = "sha256-tZDFpJg7YySJ6CrSesD9+WWZS/guQFNmpSVsMzfzbpU=";
   };
 
   build-system = [ setuptools ];
