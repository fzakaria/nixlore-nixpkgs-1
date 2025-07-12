From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] mlibc: init at 7.0.0
Date: Sat, 12 Jul 2025 10:23:38 +0000
Message-ID: <371092.rc2202495547@nixpkgs.nixlore.dev>
In-Reply-To: <371092.r3012911458@nixpkgs.nixlore.dev>
References: <371092@nixpkgs.nixlore.dev> <371092.r3012911458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371092#discussion_r2202495547
X-GitHub-Login: alyssais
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

Would be nice to set homepage. Can just point to the repo.
