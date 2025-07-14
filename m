From: "lzcunt" <lzcunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Mon, 14 Jul 2025 12:22:34 +0000
Message-ID: <371092.rc2204764989@nixpkgs.nixlore.dev>
In-Reply-To: <371092.rc2202495547@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.rc2202495547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2204764989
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

I did the repository and not the README, seems to be more common here
