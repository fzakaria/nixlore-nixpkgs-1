From: "michaelgrahamevans" <michaelgrahamevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fretboard: 5.3 -> 5.4
Date: Thu, 14 Mar 2024 12:08:52 +0000
Message-ID: <295614.rc1524728865@nixpkgs.nixlore.dev>
In-Reply-To: <295614.patch.95f5fbdbfdc3@nixpkgs.nixlore.dev>
References: <295614@nixpkgs.nixlore.dev> <295614.patch.95f5fbdbfdc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295614#discussion_r1524728865
X-GitHub-Login: michaelgrahamevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/fretboard/package.nix b/pkgs/by-name/fr/fretboard/package.nix
> @@ -13,23 +13,24 @@
>  , rustc
>  , stdenv
>  , wrapGAppsHook4
> +, darwin

nit: Should we sort these imports?
