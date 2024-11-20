From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] reuse: 4.0.3 -> 5.0.2
Date: Wed, 20 Nov 2024 16:12:30 +0000
Message-ID: <357590.patch.095b8a3af886@nixpkgs.nixlore.dev>
In-Reply-To: <357590@nixpkgs.nixlore.dev>
References: <357590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357590/commits/095b8a3af886ff9e8f9e1b04955b44163ddc031d
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/fsfe/reuse-tool/releases/tag/v5.0.0
https://github.com/fsfe/reuse-tool/releases/tag/v5.0.1
https://github.com/fsfe/reuse-tool/releases/tag/v5.0.2
---
 pkgs/development/python-modules/reuse/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/reuse/default.nix b/pkgs/development/python-modules/reuse/default.nix
index 277933b3c358..19ce6386b45e 100644
--- a/pkgs/development/python-modules/reuse/default.nix
+++ b/pkgs/development/python-modules/reuse/default.nix
@@ -13,6 +13,7 @@
   attrs,
   binaryornot,
   boolean-py,
+  click,
   debian,
   jinja2,
   license-expression,
@@ -25,14 +26,14 @@
 
 buildPythonPackage rec {
   pname = "reuse";
-  version = "4.0.3";
+  version = "5.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fsfe";
     repo = "reuse-tool";
     rev = "refs/tags/v${version}";
-    hash = "sha256-oKtQBT8tuAk4S/Sygp4qxLk4ADWDTG0MbVaL5O2qsuA=";
+    hash = "sha256-MzI3AY5WLNyCLJZM7Q5wUH3ttx+FHPlSgAfngzOgzec=";
   };
 
   outputs = [
@@ -54,6 +55,7 @@ buildPythonPackage rec {
     attrs
     binaryornot
     boolean-py
+    click
     debian
     jinja2
     license-expression
