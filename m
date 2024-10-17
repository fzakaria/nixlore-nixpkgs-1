From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/27] haskellPackages.th-abstraction: drop redundant th-abstraction constraint
Date: Thu, 17 Oct 2024 13:07:33 +0000
Message-ID: <349279.patch.bbd56990224b@nixpkgs.nixlore.dev>
In-Reply-To: <349279@nixpkgs.nixlore.dev>
References: <349279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349279/commits/bbd56990224b4dffe063ae51e73fa7f3da5799d9
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stackage already specifies == 0.5.*
---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 5a0cbef28554..c92de39944d3 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -92,7 +92,6 @@ extra-packages:
   - sbv == 7.13                         # required for pkgs.petrinizer
   - stylish-haskell == 0.14.4.0         # 2022-09-19: needed for hls on ghc 9.2
   - text == 2.0.2                       # 2023-09-14: Needed for elm (which is currently on ghc-8.10)
-  - th-abstraction < 0.6                # 2023-09-11: needed for aeson-2.2.0.0
   - warp < 3.3.31                       # 2024-03-20: for twain, which requires http2 3.0.3
   - weeder == 2.2.*                     # 2022-02-21: preserve for GHC 8.10.7
   - weeder == 2.3.*                     # 2022-05-31: preserve for GHC 9.0.2
