From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-24.05] doc/haskell: Dedup and edit justStaticExecutables
Date: Wed, 12 Jun 2024 22:43:56 +0000
Message-ID: <319407.rc1637200094@nixpkgs.nixlore.dev>
In-Reply-To: <319407.patch.0c67740589ec@nixpkgs.nixlore.dev>
References: <319407@nixpkgs.nixlore.dev> <319407.patch.0c67740589ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/319407#discussion_r1637200094
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -118,20 +118,8 @@ in
> [...]
> -  # 1. Build the impacted derivation.
> -  # 2. Run `strings` on the built binary of the impacted derivation to
> -  #    locate the store paths it depends on.
> -  # 3. Add `remove-references-to -t ${bad-store-path-in-binary}` to the
> -  #    impacted derivation's `postInstall`.
> -  #
> -  # See: https://github.com/NixOS/nixpkgs/issues/164630
> +  # See https://nixos.org/manual/nixpkgs/unstable/#haskell-packaging-helpers

```suggestion
  # See https://nixos.org/manual/nixpkgs/stable/#haskell-packaging-helpers
```
