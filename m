From: "Jairo Llopis" <yajo.sk8@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.whool: fix changelog URL
Date: Mon, 29 Jul 2024 06:42:09 +0000
Message-ID: <330794.patch.d6bf78ebb858@nixpkgs.nixlore.dev>
In-Reply-To: <330794@nixpkgs.nixlore.dev>
References: <330794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330794/commits/d6bf78ebb858978e3d31d0d05da3de28dbe9d1d8
X-GitHub-Login: yajo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tags get published usually with a `v` prefix. If not adding it, the metadata is wrong.

@moduon MT-1075
---
 pkgs/development/python-modules/whool/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/whool/default.nix b/pkgs/development/python-modules/whool/default.nix
index 3d440d73ee26..1697e319a171 100644
--- a/pkgs/development/python-modules/whool/default.nix
+++ b/pkgs/development/python-modules/whool/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage rec {
   meta = {
     description = "Standards-compliant Python build backend to package Odoo addons";
     homepage = "https://github.com/sbidoul/whool";
-    changelog = "https://github.com/sbidoul/whool/blob/${version}/CHANGELOG.md";
+    changelog = "https://github.com/sbidoul/whool/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.yajo ];
   };
