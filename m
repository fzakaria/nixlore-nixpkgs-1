From: "Aaron L. Zeng" <me@bcc32.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.caqti*: improve meta.license
Date: Mon, 27 Nov 2023 05:50:09 +0000
Message-ID: <270352.patch.d28237a2ccd8@nixpkgs.nixlore.dev>
In-Reply-To: <270352@nixpkgs.nixlore.dev>
References: <270352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270352/commits/d28237a2ccd893f57dc666db67542904cf6a5af0
X-GitHub-Login: bcc32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See #269788.
---
 pkgs/development/ocaml-modules/caqti/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/caqti/default.nix b/pkgs/development/ocaml-modules/caqti/default.nix
index 2d62ba7e0c6e..68eb2657b324 100644
--- a/pkgs/development/ocaml-modules/caqti/default.nix
+++ b/pkgs/development/ocaml-modules/caqti/default.nix
@@ -23,7 +23,7 @@ buildDunePackage rec {
 
   meta = {
     description = "Unified interface to relational database libraries";
-    license = "LGPL-3.0-or-later WITH OCaml-LGPL-linking-exception";
+    license = with lib.licenses; [ lgpl3Plus ocamlLgplLinkingException ];
     maintainers = with lib.maintainers; [ bcc32 ];
     homepage = "https://github.com/paurkedal/ocaml-caqti";
   };
