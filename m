From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Mon, 14 Jul 2025 11:57:46 +0000
Message-ID: <371092.rc2204719951@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2202495547@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2202495547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2204719951
X-GitHub-Login: lzcunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fr/freestnd-c-hdrs/package.nix b/pkgs/by-name/fr/freestnd-c-hdrs/package.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  makeFlags = [
> +    "DESTDIR=/"
> +    "PREFIX=$(out)"
> +  ];
> +
> +  meta = {
> +    description = "Headers from GCC that can be used in a freestanding environment";

Should I make it point to the README, like this: https://github.com/managarm/mlibc#mlibc? I remember this being common in NPM
