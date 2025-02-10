From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/28] haskellPackages.ghc-debug-client: remove jailbreak
Date: Mon, 10 Feb 2025 22:10:11 +0000
Message-ID: <381006.patch.72e497f92b3a@nixpkgs.nixlore.dev>
In-Reply-To: <381006@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006/commits/72e497f92b3a9ada6ac53441027e32628f25b08a
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Passes without it.
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index fca3247a972d..7bde1923511a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -309,7 +309,6 @@ self: super: {
 
   # 2025-02-10: Too strict bounds on bytestring < 0.12
   ghc-debug-common = doJailbreak super.ghc-debug-common;
-  ghc-debug-client = doJailbreak super.ghc-debug-client;
 
   # Needs older QuickCheck version
   attoparsec-varword = dontCheck super.attoparsec-varword;
