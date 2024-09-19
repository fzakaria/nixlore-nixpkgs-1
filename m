From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] [gnome] updates and fixes for gnome 47 and gcc 14
Date: Thu, 19 Sep 2024 21:29:33 +0000
Message-ID: <343127.rc1767619460@nixpkgs.nixlore.dev>
In-Reply-To: <343127@nixpkgs.nixlore.dev>
References: <343127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343127#discussion_r1767619460
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ti/tinysparql/package.nix b/pkgs/by-name/ti/tinysparql/package.nix
> @@ -104,11 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    ];
>  
> -  doCheck =
> -    # https://gitlab.gnome.org/GNOME/tinysparql/-/issues/402
> -    !stdenv.isDarwin
> -    # https://gitlab.gnome.org/GNOME/tinysparql/-/issues/398
> -    && !stdenv.is32bit;
> +  doCheck = false;

oops shouldn't have included this
