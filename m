From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.lxml-html-clean: 0.2.0 -> 0.2.2
Date: Wed, 04 Sep 2024 07:24:28 +0000
Message-ID: <339453.patch.48f6d61156be@nixpkgs.nixlore.dev>
In-Reply-To: <339453@nixpkgs.nixlore.dev>
References: <339453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339453/commits/48f6d61156be2dc27bcc60dd397252cffbd85476
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/fedora-python/lxml_html_clean/compare/refs/tags/0.2.0...0.2.2

Changelog: https://github.com/fedora-python/lxml_html_clean/blob/0.2.2/CHANGES.rst
---
 pkgs/development/python-modules/lxml-html-clean/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lxml-html-clean/default.nix b/pkgs/development/python-modules/lxml-html-clean/default.nix
index 0215f85215dc..3b0308fe24c7 100644
--- a/pkgs/development/python-modules/lxml-html-clean/default.nix
+++ b/pkgs/development/python-modules/lxml-html-clean/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "lxml-html-clean";
-  version = "0.2.0";
+  version = "0.2.2";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "fedora-python";
     repo = "lxml_html_clean";
     rev = "refs/tags/${version}";
-    hash = "sha256-3ifuEgjCLDj0dBh9AbjAT/hNFGfINbvyjgRuxIRuarw=";
+    hash = "sha256-DiHbO2m/JckdXFMU7/LAW2hkyskqWtrQ93sgsVcdDSo=";
   };
 
   build-system = [ setuptools ];
