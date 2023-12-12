From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Changes to build GHC 9.8 (and HLS) on `aarch64-darwin`
Date: Tue, 12 Dec 2023 12:09:59 +0000
Message-ID: <273710.rc1423902166@nixpkgs.nixlore.dev>
In-Reply-To: <273710.patch.c238ff1fff06@nixpkgs.nixlore.dev>
References: <273710@nixpkgs.nixlore.dev> <273710.patch.c238ff1fff06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273710#discussion_r1423902166
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.8.x.nix
> @@ -48,27 +49,119 @@ self: super: {
> [...]
> +  aeson-pretty = super.aeson-pretty_0_8_10;
> +  attoparsec-aeson = super.attoparsec-aeson_2_2_0_1;
> +  alex = super.alex_3_4_0_1;
> +  bifunctors = super.bifunctors_5_6_1;
> +  cabal-install-solver = super.cabal-install-solver_3_10_2_1;
> +  doctest = super.doctest_0_22_2;
> +  free = super.free_5_2;
> +  # ghc-lib 9.8.1.20231121 required for Cabal to build: https://github.com/digital-asset/ghc-lib/issues/495

```suggestion
  # ghc-lib 9.8.1.20231121 required so that correct Cabal files are generated: https://github.com/digital-asset/ghc-lib/issues/495
```
