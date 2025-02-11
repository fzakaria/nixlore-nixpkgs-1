From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/49] haskellPacakges.hermes-json: update jailbreak comment
Date: Tue, 11 Feb 2025 20:14:02 +0000
Message-ID: <381264.patch.b5d3b734e4ca@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/b5d3b734e4cac69bb8fbb9ab7c8a364a1c383ffc
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 0f26d484d9ca..fd3cd2eb0563 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2386,8 +2386,7 @@ self: super: {
   clash-prelude = dontCheck super.clash-prelude;
 
   hermes-json = overrideCabal (drv: {
-    # Upper bounds are too strict:
-    # https://github.com/velveteer/hermes/pull/22
+    # 2025-02-11: Upper bounds on hedgehog < 1.5 too strict.
     jailbreak = true;
 
     # vendored simdjson breaks with clang-19. apply patches that work with
