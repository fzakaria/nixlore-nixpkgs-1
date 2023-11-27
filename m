From: "patka-123" <patka-123@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tox-prpl: drop
Date: Mon, 27 Nov 2023 15:05:12 +0000
Message-ID: <270105.rc1406299619@nixpkgs.nixlore.dev>
In-Reply-To: <270105.rc1406279788@nixpkgs.nixlore.dev>
References: <270105@nixpkgs.nixlore.dev> <270105.rc1406279788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270105#discussion_r1406299619
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -913,6 +913,7 @@ mapAliases ({
>    tkcvs = tkrev; # Added 2022-03-07
>    tokodon = plasma5Packages.tokodon;
>    tor-browser-bundle-bin = tor-browser; # Added 2023-09-23
> +  tox-prpl = throw "'tox-prpl' has been removed, as it was broken and unmaintained"; # Added 2023-11-26

Oops, fixed.
