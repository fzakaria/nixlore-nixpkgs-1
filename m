From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] postgresqlPackages.timescaledb: 2.14.2 -> 2.17.2; adopt, nixfmt; postgresqlPackages.timescaledb_toolkit: 1.18.0 -> 1.19.0
Date: Wed, 20 Nov 2024 20:16:44 +0000
Message-ID: <348223.rc1850928542@nixpkgs.nixlore.dev>
In-Reply-To: <348223.rc1850893563@nixpkgs.nixlore.dev>
References: <348223@nixpkgs.nixlore.dev> <348223.rc1850893563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348223#discussion_r1850928542
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-pgrx/default.nix b/pkgs/development/tools/rust/cargo-pgrx/default.nix
> @@ -77,4 +77,11 @@ in
>      hash = "sha256-0m9oaqjU42RYyttkTihADDrRMjr2WoK/8sInZALeHws=";
>      cargoHash = "sha256-9XTIcpoCnROP63ZTDgMMMmj0kPggiTazKlKQfCgXKzk=";
>    };
> +
> +  cargo-pgrx_0_12_6 = generic {

> Should we remove it?

Go for it.
I wouldn't do it on stable, but that's not the case here.

>  I wonder whether we should take responsibility for this with the @NixOS/postgres team as well?

Sounds good. Do you want to file a PR for that?
