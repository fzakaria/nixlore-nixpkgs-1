From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.haskore: fixed broken package (doJailbreak, dontCheck)
Date: Wed, 25 Jun 2025 13:30:18 +0000
Message-ID: <419877.rc2166726830@nixpkgs.nixlore.dev>
In-Reply-To: <419877.patch.0edfc9c6ca0a@nixpkgs.nixlore.dev>
References: <419877@nixpkgs.nixlore.dev> <419877.patch.0edfc9c6ca0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419877#discussion_r2166726830
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -2465,7 +2465,6 @@ broken-packages:
>    - haskoin # failure in job https://hydra.nixos.org/build/233201668 at 2023-09-02
>    - haskoin-util # failure in job https://hydra.nixos.org/build/233222171 at 2023-09-02
>    - haskoin-wallet # failure in job https://hydra.nixos.org/build/233206922 at 2023-09-02
> -  - haskore # failure in job https://hydra.nixos.org/build/233238668 at 2023-09-02

Removing here is the first step, now you need to run `maintainers/scripts/haskell/regenerate-hackage-packages.sh --fast` as well. Only then the package becomes actually unbroken.
