From: "Paul-Nicolas Madelaine" <pnm@pnm.tf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] fstar: remove unnecessary line
Date: Fri, 22 Dec 2023 00:20:48 +0000
Message-ID: <275924.patch.7653ecc0d59d@nixpkgs.nixlore.dev>
In-Reply-To: <275924@nixpkgs.nixlore.dev>
References: <275924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275924/commits/7653ecc0d59d58aa7810c10ac8134f803a5e56e6
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/fstar/dune.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/fstar/dune.nix b/pkgs/development/compilers/fstar/dune.nix
index ef2d82647a1b..1ca476838c8b 100644
--- a/pkgs/development/compilers/fstar/dune.nix
+++ b/pkgs/development/compilers/fstar/dune.nix
@@ -20,8 +20,6 @@ buildDunePackage {
   pname = "fstar";
   inherit version src;
 
-  duneVersion = "3";
-
   postPatch = ''
     patchShebangs ocaml/fstar-lib/make_fstar_version.sh
     cd ocaml
