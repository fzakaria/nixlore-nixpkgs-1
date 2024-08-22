From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.mini-*
Date: Thu, 22 Aug 2024 11:48:02 +0000
Message-ID: <331156.rc1726905433@nixpkgs.nixlore.dev>
In-Reply-To: <331156.patch.f62493c03743@nixpkgs.nixlore.dev>
References: <331156@nixpkgs.nixlore.dev> <331156.patch.f62493c03743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331156#discussion_r1726905433
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -6228,18 +6228,510 @@ final: prev:
> [...]
> +    version = "2024-08-18";
>      src = fetchFromGitHub {
>        owner = "echasnovski";
>        repo = "mini.nvim";
> -      rev = "af673d8523c5c2c5ff0a53b1e42a296ca358dcc7";
> -      sha256 = "0rky24war90avndgm9fji0f20d24bgyc3s1spgw5lw443wh9vizl";
> +      rev = "d6e6a6fb010cc452b491704aa9ecc96a8aa2cde1";
> +      sha256 = "1kxav8z9c40avjqv6npddbvvmjbhn4h291x0qhls9v6ai145spgn";

Looks like you accidentally updated main plugin, but I don't think this is an issue
