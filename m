From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages: clean up broken packages' configuration
Date: Fri, 14 Feb 2025 17:35:38 +0000
Message-ID: <381864.rc1956506904@nixpkgs.nixlore.dev>
In-Reply-To: <381864.rc1955374755@nixpkgs.nixlore.dev>
References: <381864@nixpkgs.nixlore.dev> <381864.rc1955374755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381864#discussion_r1956506904
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -2452,7 +2446,6 @@ broken-packages:
>    - hastache # failure in job https://hydra.nixos.org/build/233224317 at 2023-09-02
>    - haste # failure in job https://hydra.nixos.org/build/233238510 at 2023-09-02
>    - haste-prim # failure in job https://hydra.nixos.org/build/233203281 at 2023-09-02
> -  - hasura-ekg-core # failure in job https://hydra.nixos.org/build/233211397 at 2023-09-02

Removed this change from here, so we don't get merge conflicts with #381911.
