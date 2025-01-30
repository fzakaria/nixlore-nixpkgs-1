From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.fused-effects-readline: remove jailbreak
Date: Thu, 30 Jan 2025 06:11:21 +0000
Message-ID: <377899.patch.396f1a6f5e05@nixpkgs.nixlore.dev>
In-Reply-To: <377899@nixpkgs.nixlore.dev>
References: <377899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377899/commits/396f1a6f5e0571362056be913681ad42907c6b18
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c83fe018713b..0f6ee4cbef2c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -265,7 +265,6 @@ self: super: {
   cabal-plan = doJailbreak super.cabal-plan;
 
   # support for transformers >= 0.6
-  fused-effects-readline = doJailbreak super.fused-effects-readline;
   lifted-base = appendPatch (fetchpatch {
     url = "https://github.com/basvandijk/lifted-base/commit/6b61483ec7fd0d5d5d56ccb967860d42740781e8.patch";
     sha256 = "sha256-b29AVDiEMcShceRJyKEauK/411UkOh3ME9AnKEYvcEs=";
