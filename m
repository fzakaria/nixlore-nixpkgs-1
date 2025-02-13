From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] odoo: 18.0.20241010 -> 18.0.20250213
Date: Thu, 13 Feb 2025 17:20:24 +0000
Message-ID: <381818.patch.302c6450deb8@nixpkgs.nixlore.dev>
In-Reply-To: <381818@nixpkgs.nixlore.dev>
References: <381818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381818/commits/302c6450deb86796de6312b8edf29c7094b8aa28
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odoo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/od/odoo/package.nix b/pkgs/by-name/od/odoo/package.nix
index 46ccb1773b44..856ddddd0f94 100644
--- a/pkgs/by-name/od/odoo/package.nix
+++ b/pkgs/by-name/od/odoo/package.nix
@@ -10,7 +10,7 @@
 
 let
   odoo_version = "18.0";
-  odoo_release = "20241010";
+  odoo_release = "20250213";
   python = python312.override {
     self = python;
   };
@@ -25,7 +25,7 @@ python.pkgs.buildPythonApplication rec {
     # find latest version on https://nightly.odoo.com/${odoo_version}/nightly/src
     url = "https://nightly.odoo.com/${odoo_version}/nightly/src/odoo_${version}.zip";
     name = "odoo-${version}";
-    hash = "sha256-TUfLyB0m8XyEiS493Q/ECgSJutAd1rtWX93f3mwfOK0="; # odoo
+    hash = "sha256-iohlJ5OQ10iUaWjC4AFYmBwXuf9OOXAdCgdhdJAchYQ="; # odoo
   };
 
   makeWrapperArgs = [
