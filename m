From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.ghc-datasize: unbreak
Date: Sun, 19 Jan 2025 18:53:06 +0000
Message-ID: <375121.rc1921612517@nixpkgs.nixlore.dev>
In-Reply-To: <375121.patch.28ce74e360c0@nixpkgs.nixlore.dev>
References: <375121@nixpkgs.nixlore.dev> <375121.patch.28ce74e360c0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375121#discussion_r1921612517
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -4990,6 +4989,7 @@ broken-packages:
>    - rattle # failure in job https://hydra.nixos.org/build/233234335 at 2023-09-02
>    - rattletrap # failure in job https://hydra.nixos.org/build/233206840 at 2023-09-02
>    - raven-haskell-scotty # failure in job https://hydra.nixos.org/build/233244270 at 2023-09-02
> +  - raw # fails to build after unbreaking ghc-datasize at 2025-01-19

Should be raw**r**, right?
