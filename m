From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/49] haskellPackages.rdf: remove jailbreak
Date: Tue, 11 Feb 2025 20:14:03 +0000
Message-ID: <381264.patch.7bb0acef5999@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/7bb0acef59990cf24a7d2056182fb74bda362c50
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works!
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fd3cd2eb0563..5b7a3e10a354 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2504,10 +2504,6 @@ self: super: {
   # We provide newer dependencies than upstream expects.
   swarm = doJailbreak super.swarm;
 
-  # Too strict upper bound on bytestring
-  # https://github.com/TravisWhitaker/rdf/issues/8
-  rdf = doJailbreak super.rdf;
-
   # random <1.2
   unfoldable = doJailbreak super.unfoldable;
 
