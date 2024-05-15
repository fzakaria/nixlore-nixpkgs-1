From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/87] haskellPackages: update stackage and hackage
Date: Wed, 15 May 2024 08:11:26 +0000
Message-ID: <307204.rc1601161569@nixpkgs.nixlore.dev>
In-Reply-To: <307204.rc1601145335@nixpkgs.nixlore.dev>
References: <307204@nixpkgs.nixlore.dev> <307204.rc1601145335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/307204#discussion_r1601161569
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -736,6 +737,7 @@ broken-packages:
>    - changelog-d # failure in job https://hydra.nixos.org/build/253689337 at 2024-03-31
>    - changelog-d # failure in job https://hydra.nixos.org/build/255671571 at 2024-04-16
>    - changelog-d # failure in job https://hydra.nixos.org/build/257082502 at 2024-04-27
> +  - changelog-d # failure in job https://hydra.nixos.org/build/259607598 at 2024-05-15

Oh, it's defined in `non-hackage-packages.nix`, so doesn't actually get marked broken.
