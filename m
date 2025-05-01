From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [haskell-updates] haskellPackages.crux: unbreak
Date: Thu, 01 May 2025 20:46:48 +0000
Message-ID: <403343.rc2070785448@nixpkgs.nixlore.dev>
In-Reply-To: <403343.patch.eae7f8f82d10@nixpkgs.nixlore.dev>
References: <403343@nixpkgs.nixlore.dev> <403343.patch.eae7f8f82d10@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403343#discussion_r2070785448
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -1082,10 +1082,8 @@ broken-packages:
>    - crockford # failure in job https://hydra.nixos.org/build/233210759 at 2023-09-02
>    - crocodile # failure in job https://hydra.nixos.org/build/233222277 at 2023-09-02
>    - cronus # failure in job https://hydra.nixos.org/build/233225303 at 2023-09-02
> -  - crucibile-llvm # what4 >=1.7 https://hydra.nixos.org/build/295428376

I wonder whether we have more typing mistakes in broken.yaml, that don't actually have any effect (there is an additional `i` in here). Maybe I can check for eval failures in the `unbreak.nu` script...
