From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] wrangler: init at 3.62.0
Date: Wed, 10 Jul 2024 08:52:19 +0000
Message-ID: <322573.rc1671889747@nixpkgs.nixlore.dev>
In-Reply-To: <322573.rc1671863611@nixpkgs.nixlore.dev>
References: <322573@nixpkgs.nixlore.dev> <322573.rc1671863611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322573#discussion_r1671889747
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    license = with lib.licenses; [
> +      mit
> +      apsl20
> +    ];
> +    maintainers = with lib.maintainers; [
> +      seanrmurphy
> +      dezren39
> +    ];

> Not setting `platforms`?

Unresolved.
