From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] haskellPackages: remove changelog-d
Date: Thu, 13 Feb 2025 21:35:29 +0000
Message-ID: <381864.patch.cf1abf5e0a13@nixpkgs.nixlore.dev>
In-Reply-To: <381864@nixpkgs.nixlore.dev>
References: <381864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381864/commits/cf1abf5e0a13fdf8bfd47dfbc17f74ee5b34e80d
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This package is not defined in hackage-packages.nix.
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml  | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 30c39e00b09a..87b7e29485f5 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -744,13 +744,6 @@ broken-packages:
   - chakra # failure in job https://hydra.nixos.org/build/282936173 at 2024-12-24
   - chalkboard # failure in job https://hydra.nixos.org/build/234453414 at 2023-09-13
   - chalmers-lava2000 # failure in job https://hydra.nixos.org/build/233239592 at 2023-09-02
-  - changelog-d # failure in job https://hydra.nixos.org/build/252716175 at 2024-03-16
-  - changelog-d # failure in job https://hydra.nixos.org/build/253689337 at 2024-03-31
-  - changelog-d # failure in job https://hydra.nixos.org/build/255671571 at 2024-04-16
-  - changelog-d # failure in job https://hydra.nixos.org/build/257082502 at 2024-04-27
-  - changelog-d # failure in job https://hydra.nixos.org/build/259607598 at 2024-05-15
-  - changelog-d # failure in job https://hydra.nixos.org/build/259957724 at 2024-05-19
-  - changelog-d # failure in job https://hydra.nixos.org/build/260724402 at 2024-05-25
   - changelogged # failure in job https://hydra.nixos.org/build/233211675 at 2023-09-02
   - character-cases # failure in job https://hydra.nixos.org/build/233197636 at 2023-09-02
   - charter # failure in job https://hydra.nixos.org/build/233237264 at 2023-09-02
