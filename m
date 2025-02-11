From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/49] haskellPackages.cases: remove jailbreak
Date: Tue, 11 Feb 2025 20:14:04 +0000
Message-ID: <381264.patch.c80789d678cd@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/c80789d678cd29be4c846e257691394b2767a12a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Works!
---
 pkgs/development/haskell-modules/configuration-common.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5b7a3e10a354..7c1926698e0f 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2513,9 +2513,6 @@ self: super: {
   # transformers <0.3
   monads-fd = doJailbreak super.monads-fd;
 
-  # HTF <0.15
-  cases = doJailbreak super.cases;
-
   # exceptions <0.9
   eprocess = doJailbreak super.eprocess;
 
