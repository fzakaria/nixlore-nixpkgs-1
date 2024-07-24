From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages.dates_calc: 0.0.4 -> 0.0.6
Date: Wed, 24 Jul 2024 00:33:16 +0000
Message-ID: <329538.patch.e58be96f5a2a@nixpkgs.nixlore.dev>
In-Reply-To: <329538@nixpkgs.nixlore.dev>
References: <329538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329538/commits/e58be96f5a2a1853a10223a0a9465c5d6974510a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/dates_calc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/dates_calc/default.nix b/pkgs/development/ocaml-modules/dates_calc/default.nix
index d577cd61664a..e1def37250e7 100644
--- a/pkgs/development/ocaml-modules/dates_calc/default.nix
+++ b/pkgs/development/ocaml-modules/dates_calc/default.nix
@@ -4,7 +4,7 @@
 
 buildDunePackage rec {
   pname = "dates_calc";
-  version = "0.0.4";
+  version = "0.0.6";
 
   minimalOCamlVersion = "4.11";
   duneVersion = "3";
@@ -13,7 +13,7 @@ buildDunePackage rec {
     owner = "catalalang";
     repo = "dates-calc";
     rev = version;
-    sha256 = "sha256-tpKOoPVXkg/k+NW5R8A4fGAKhdMn9UcqMogCjafJuw4=";
+    sha256 = "sha256-B4li8vIK6AnPXJ1QSJ8rtr+JOcy4+h5sc1SH97U+Vgw=";
   };
 
   propagatedBuildInputs = [];
