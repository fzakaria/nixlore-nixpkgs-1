From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.backoff: 0.1.0 -> 0.1.1
Date: Wed, 02 Oct 2024 23:22:02 +0000
Message-ID: <346028.patch.8c78ce46de8a@nixpkgs.nixlore.dev>
In-Reply-To: <346028@nixpkgs.nixlore.dev>
References: <346028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346028/commits/8c78ce46de8ad94815a40149624c7bd88d611aff
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/backoff/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/ocaml-modules/backoff/default.nix b/pkgs/development/ocaml-modules/backoff/default.nix
index 5f8f7a12d79b..75ee51ede5c7 100644
--- a/pkgs/development/ocaml-modules/backoff/default.nix
+++ b/pkgs/development/ocaml-modules/backoff/default.nix
@@ -2,11 +2,11 @@
 
 buildDunePackage rec {
   pname = "backoff";
-  version = "0.1.0";
+  version = "0.1.1";
 
   src = fetchurl {
     url = "https://github.com/ocaml-multicore/backoff/releases/download/${version}/backoff-${version}.tbz";
-    hash = "sha256-EaSseCKekNE03gaNiqh5Y11r8TF9XulR9AZboPWMIwA=";
+    hash = "sha256-AL6jEbInsbwKVYedpNzjix/YRHtOTizxk6aVNzesnwM=";
   };
 
   doCheck = true;
@@ -20,5 +20,5 @@ buildDunePackage rec {
     maintainers = [ lib.maintainers.vbgl ];
   };
 
-  minimalOCamlVersion = "4.13";
+  minimalOCamlVersion = "4.12";
 }
