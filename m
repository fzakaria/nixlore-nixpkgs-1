From: "Felix Leitz" <felix.leitz@active-group.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Unbreak haskellPackages.monomer-hagrid
Date: Mon, 18 Nov 2024 11:56:44 +0000
Message-ID: <356936.patch.e617160a12b2@nixpkgs.nixlore.dev>
In-Reply-To: <356936@nixpkgs.nixlore.dev>
References: <356936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356936/commits/e617160a12b2969e73c5a0556cb8ab1321e8b285
X-GitHub-Login: lzszt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index d51851b2c471..2378aaa47ace 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -212157,7 +212157,6 @@ self: {
        description = "A datagrid widget for the Monomer library";
        license = lib.licenses.mit;
        hydraPlatforms = lib.platforms.none;
-       broken = true;
      }) {};
 
   "monomorphic" = callPackage
