From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages: wrap up loose ends in js context
Date: Wed, 19 Jun 2024 11:43:31 +0000
Message-ID: <321004.rc1646014918@nixpkgs.nixlore.dev>
In-Reply-To: <321004.patch.e9a349aea9bf@nixpkgs.nixlore.dev>
References: <321004@nixpkgs.nixlore.dev> <321004.patch.e9a349aea9bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321004#discussion_r1646014918
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix b/pkgs/development/haskell-modules/configuration-ghcjs-8.x.nix
> @@ -24,6 +24,13 @@ self: super:
>      aeson = self.aeson_1_5_6_0;
>    });
>  
> +  # Some Hackage packages reference this attribute, which exists only in the
> +  # GHCJS package set. We provide a dummy version here to fix potential

This is the definition of the ghcjs package set?
