From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tox-prpl: drop
Date: Mon, 27 Nov 2023 14:51:23 +0000
Message-ID: <270105.rc1406279788@nixpkgs.nixlore.dev>
In-Reply-To: <270105@nixpkgs.nixlore.dev>
References: <270105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270105#discussion_r1406279788
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -913,6 +913,7 @@ mapAliases ({
>    tkcvs = tkrev; # Added 2022-03-07
>    tokodon = plasma5Packages.tokodon;
>    tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
> +  tox-prpl = throw "'tox-prpl' has been removed, as it was broken and unmaintained"; # Added 2023-11-26

This attribute never existed at top-level, so adding a throw here makes no sense.

I would say it isn't referenced anywhere right now, so nowhere to add an alias.
