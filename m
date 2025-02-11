From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/49] haskellPackages.table-layout: update jailbreak comment
Date: Tue, 11 Feb 2025 20:13:50 +0000
Message-ID: <381264.patch.a01dd4842770@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/a01dd48427702f7b20c5d7a740e415b4091bd68d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4b75ba4882d3..cc527967c82f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2114,8 +2114,7 @@ self: super: {
     testFlags = [ "-j1" ];
   } super.libarchive;
 
-  # Too strict bounds on QuickCheck
-  # https://github.com/muesli4/table-layout/issues/16
+  # 2025-02-11: Too strict bounds on doclayout < 0.5
   table-layout = doJailbreak super.table-layout;
 
   # https://github.com/plow-technologies/hspec-golden-aeson/issues/17
