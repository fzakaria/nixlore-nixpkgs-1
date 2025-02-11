From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/49] haskellPackages.shower: update jailbreak comment
Date: Tue, 11 Feb 2025 20:13:57 +0000
Message-ID: <381264.patch.ece5e54ecf17@nixpkgs.nixlore.dev>
In-Reply-To: <381264@nixpkgs.nixlore.dev>
References: <381264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381264/commits/ece5e54ecf176ade1d80c32f4cd4c08e3dbb07c7
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 274a2225725f..088b3697f949 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2278,7 +2278,7 @@ self: super: {
   # 2025-02-11: Too strict bounds on hedgehog < 1.5, hspec-hedgehog < 0.2
   validation-selective = doJailbreak super.validation-selective;
 
-  # 2022-03-16: strict upper bounds https://github.com/monadfix/shower/issues/18
+  # 2025-02-11: strict upper bounds on base < 4.18
   shower = doJailbreak super.shower;
 
   # Test suite isn't supposed to succeed yet, apparently…
