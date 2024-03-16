From: =?utf-8?q?Na=C3=AFm_Favier?= <n@monade.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] haskellPackages.haskell-to-elm: remove generics-sop override
Date: Sat, 16 Mar 2024 23:25:37 +0000
Message-ID: <296524.patch.e1140ba5263b@nixpkgs.nixlore.dev>
In-Reply-To: <296524@nixpkgs.nixlore.dev>
References: <296524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296524/commits/e1140ba5263bb49fe95a9fd0dc49cf8364b11d93
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 20c983669500..b161b6fb44df 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2975,6 +2975,6 @@ self: super: {
       rev = "52ab086a320a14051aa38d0353d957fb6b2525e9";
       hash = "sha256-j6F4WplJy7NyhTAuiDd/tHT+Agk1QdyPjOEkceZSxq8=";
     };
-  } (super.haskell-to-elm.override { generics-sop = self.generics-sop_0_5_1_4; } );
+  } super.haskell-to-elm.override;
 
 } // import ./configuration-tensorflow.nix {inherit pkgs haskellLib;} self super
