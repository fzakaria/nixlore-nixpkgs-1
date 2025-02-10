From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/28] haskellPackages.tasty-sugar: update jailbreak comment
Date: Mon, 10 Feb 2025 22:10:15 +0000
Message-ID: <381006.patch.d08ca320ac3b@nixpkgs.nixlore.dev>
In-Reply-To: <381006@nixpkgs.nixlore.dev>
References: <381006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381006/commits/d08ca320ac3b03e2c30aacc4ab294fd3549f1889
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 24a9abdcc1a9..b6aa4cc04451 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -910,8 +910,7 @@ self: super: {
   # 2025-02-10: Too strict bounds on doctest < 0.22
   tasty-checklist = doJailbreak super.tasty-checklist;
 
-  # Too strict lower bound on tasty-hedgehog
-  # https://github.com/qfpl/tasty-hedgehog/issues/70
+  # 2025-02-10: Too strict bounds on hedgehog < 1.5
   tasty-sugar = doJailbreak super.tasty-sugar;
 
   # Too strict lower bound on aeson
