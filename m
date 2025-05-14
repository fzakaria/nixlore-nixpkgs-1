From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] varnish{60,76,77} security updates
Date: Wed, 14 May 2025 21:14:11 +0000
Message-ID: <407007.rc2089764524@nixpkgs.nixlore.dev>
In-Reply-To: <407007.rc2089266384@nixpkgs.nixlore.dev>
References: <407007@nixpkgs.nixlore.dev> <407007.rc2089266384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407007#discussion_r2089764524
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/varnish/default.nix b/pkgs/servers/varnish/default.nix
> @@ -91,17 +91,17 @@ in
> [...]
>    varnish60 = common {
> -    version = "6.0.13";
> -    hash = "sha256-DcpilfnGnUenIIWYxBU4XFkMZoY+vUK/6wijZ7eIqbo=";
> +    version = "6.0.14";
> +    hash = "sha256-tZlBf3ppntxxYSufEJ86ot6ujvnbfIyZOu9B3kDJ72k=";
>    };
>    # EOL 2025-09-15
>    varnish76 = common {

It should probably be. still want to merge this first tho.
