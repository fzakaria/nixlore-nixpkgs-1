From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.http-api-data: jailbreak on 4.12
Date: Fri, 14 Feb 2025 01:36:32 +0000
Message-ID: <381916.patch.3fffd09fec5e@nixpkgs.nixlore.dev>
In-Reply-To: <381916@nixpkgs.nixlore.dev>
References: <381916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381916/commits/3fffd09fec5e14cd7f5d6fbbd48a1d5a547e1da0
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
index bcc254bda498..044cb28d1093 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.12.x.nix
@@ -93,6 +93,7 @@ with haskellLib;
   #
   lucid = doJailbreak super.lucid; # base <4.21
   ed25519 = doJailbreak super.ed25519; # https://github.com/thoughtpolice/hs-ed25519/issues/39
+  http-api-data = doJailbreak super.http-api-data; # base < 4.21
   servant = doJailbreak super.servant; # base < 4.21
 
   # Test suite issues
