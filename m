From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] ocamlPackages.eliom: mark as broken
Date: Tue, 27 May 2025 20:10:24 +0000
Message-ID: <411517.patch.b7edca57dc14@nixpkgs.nixlore.dev>
In-Reply-To: <411517@nixpkgs.nixlore.dev>
References: <411517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411517/commits/b7edca57dc140781b6e6bf28a3f35ec9bf2b2da6
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/eliom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/eliom/default.nix b/pkgs/development/ocaml-modules/eliom/default.nix
index 38f02a0be256..dd058c0eecc4 100644
--- a/pkgs/development/ocaml-modules/eliom/default.nix
+++ b/pkgs/development/ocaml-modules/eliom/default.nix
@@ -69,7 +69,7 @@ buildDunePackage rec {
     '';
 
     license = lib.licenses.lgpl21;
-    broken = lib.versionAtLeast ocaml.version "5.3";
+    broken = true;
     maintainers = [ lib.maintainers.gal_bolle ];
   };
 }
