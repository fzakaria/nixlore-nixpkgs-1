From: "Martin Milata" <martin@martinmilata.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sympa: remove mmilata from maintainers
Date: Wed, 12 Feb 2025 17:40:30 +0000
Message-ID: <381508.patch.8fa9a9bf44ff@nixpkgs.nixlore.dev>
In-Reply-To: <381508@nixpkgs.nixlore.dev>
References: <381508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381508/commits/8fa9a9bf44ff0df8b709f28962fc9596e71c7c7d
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/sympa.nix | 1 -
 nixos/tests/sympa.nix                 | 2 +-
 pkgs/by-name/sy/sympa/package.nix     | 1 -
 3 files changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
index c1a833528b0f..f8cd19691926 100644
--- a/nixos/modules/services/mail/sympa.nix
+++ b/nixos/modules/services/mail/sympa.nix
@@ -656,7 +656,6 @@ in
   };
 
   meta.maintainers = with lib.maintainers; [
-    mmilata
     sorki
   ];
 }
diff --git a/nixos/tests/sympa.nix b/nixos/tests/sympa.nix
index fea12926cdad..57284b75643e 100644
--- a/nixos/tests/sympa.nix
+++ b/nixos/tests/sympa.nix
@@ -2,7 +2,7 @@ import ./make-test-python.nix (
   { pkgs, lib, ... }:
   {
     name = "sympa";
-    meta.maintainers = with lib.maintainers; [ mmilata ];
+    meta.maintainers = with lib.maintainers; [ ];
 
     nodes.machine =
       { ... }:
diff --git a/pkgs/by-name/sy/sympa/package.nix b/pkgs/by-name/sy/sympa/package.nix
index 83018f0c72e0..7af75ae5ad18 100644
--- a/pkgs/by-name/sy/sympa/package.nix
+++ b/pkgs/by-name/sy/sympa/package.nix
@@ -123,7 +123,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     maintainers = with maintainers; [
       sorki
-      mmilata
     ];
     platforms = platforms.all;
   };
