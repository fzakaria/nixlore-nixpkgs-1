From: "alexfmpe" <alexfmpe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.beam-postgres: fix build
Date: Sat, 16 Nov 2024 06:02:34 +0000
Message-ID: <356378.rc1844917720@nixpkgs.nixlore.dev>
In-Reply-To: <356378.patch.a9e49671459c@nixpkgs.nixlore.dev>
References: <356378@nixpkgs.nixlore.dev> <356378.patch.a9e49671459c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356378#discussion_r1844917720
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -6016,7 +6016,6 @@ broken-packages:
>    - terntup # failure in job https://hydra.nixos.org/build/233203746 at 2023-09-02
>    - tersmu # failure in job https://hydra.nixos.org/build/233253842 at 2023-09-02
>    - testCom # failure in job https://hydra.nixos.org/build/233210118 at 2023-09-02
> -  - testcontainers # failure in job https://hydra.nixos.org/build/233226596 at 2023-09-02

`regenerate-hackage-packages.sh`  is giving me errors when building python stuff.
