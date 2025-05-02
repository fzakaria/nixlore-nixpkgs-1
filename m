From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/53] haskellPackages: Stackage 23.17 -> 23.19
Date: Fri, 02 May 2025 10:29:18 +0000
Message-ID: <401105.rc2071418675@nixpkgs.nixlore.dev>
In-Reply-To: <401105.rc2071413659@nixpkgs.nixlore.dev>
References: <401105@nixpkgs.nixlore.dev> <401105.rc2071413659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401105#discussion_r2071418675
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
> @@ -11,8 +11,12 @@ broken-packages:
> [...]
>    - abnf # failure in job https://hydra.nixos.org/build/233238839 at 2023-09-02
>    - AbortT-transformers # failure in job https://hydra.nixos.org/build/233210345 at 2023-09-02
> +  - abstract-par-accelerate # failure in job https://hydra.nixos.org/build/296049870 at 2025-05-02
>    - abt # failure in job https://hydra.nixos.org/build/233201301 at 2023-09-02
>    - AC-BuildPlatform # failure in job https://hydra.nixos.org/build/233219130 at 2023-09-02
> +  - accelerate-fftw # failure in job https://hydra.nixos.org/build/296049868 at 2025-05-02
> +  - accelerate-random # failure in job https://hydra.nixos.org/build/296049869 at 2025-05-02
> +  - accelerate-utility # failure in job https://hydra.nixos.org/build/296049871 at 2025-05-02

Given that the accelerate packages have been broken since 2018 or even 2016 in some cases, I've also concluded that we don't need to figure out what's wrong right now at least.
