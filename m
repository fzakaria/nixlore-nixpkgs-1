From: "~ Abdulkarim" <47043905+1AbdulkarimMousa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update package.nix
Date: Mon, 30 Jun 2025 17:00:09 +0000
Message-ID: <421296.patch.320bcbf7cc7d@nixpkgs.nixlore.dev>
In-Reply-To: <421296@nixpkgs.nixlore.dev>
References: <421296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421296/commits/320bcbf7cc7da5e9133eee9774a91e52f28b4e7b
X-GitHub-Login: 1AbdulkarimMousa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pname = "odoo" is changed to pname = "odoo18"
---
 pkgs/by-name/od/odoo/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/od/odoo/package.nix b/pkgs/by-name/od/odoo/package.nix
index ceef961f1fd8..855b32200b99 100644
--- a/pkgs/by-name/od/odoo/package.nix
+++ b/pkgs/by-name/od/odoo/package.nix
@@ -15,7 +15,7 @@ let
   };
 in
 python.pkgs.buildPythonApplication rec {
-  pname = "odoo";
+  pname = "odoo18";
   version = "${odoo_version}.${odoo_release}";
 
   format = "setuptools";
