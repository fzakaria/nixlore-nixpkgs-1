From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/49] haskellPackages.ema: update jailbreak comment
Date: Tue, 11 Feb 2025 20:13:58 +0000
Message-ID: <381264.patch.0cee96212dbf@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/0cee96212dbf7294673a2cca060f9f46c5cf25e2
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 088b3697f949..d6809caef9e0 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2298,7 +2298,7 @@ self: super: {
     Cabal-syntax = self.Cabal-syntax_3_10_3_0;
   });
 
-  # 2023-07-18: https://github.com/srid/ema/issues/156
+  # 2025-02-11: Too strict bounds on base < 4.17
   ema = doJailbreak super.ema;
 
   # Too strict bounds on text and tls
