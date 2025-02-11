From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/49] haskellPackages.fast-builder: remove jailbreak
Date: Tue, 11 Feb 2025 20:14:06 +0000
Message-ID: <381264.patch.77696c31899d@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/77696c31899d89fd164c2cdc68742dc375f57496
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works!
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fe5e16d851b5..2c3a4a6bdf1b 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2576,9 +2576,6 @@ self: super: {
   # unix-compat <0.5
   hxt-cache = doJailbreak super.hxt-cache;
 
-  # base <4.16
-  fast-builder = doJailbreak super.fast-builder;
-
   # QuickCheck <2.14
   term-rewriting = doJailbreak super.term-rewriting;
 
