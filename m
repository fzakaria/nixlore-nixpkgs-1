From: "Sleepful" <Sleepful@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kimai: init at 2.10.0
Date: Fri, 15 Mar 2024 03:48:43 +0000
Message-ID: <296049.rc1525724000@nixpkgs.nixlore.dev>
In-Reply-To: <296049.rc1525702653@nixpkgs.nixlore.dev>
References: <296049@nixpkgs.nixlore.dev> <296049.rc1525702653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296049#discussion_r1525724000
X-GitHub-Login: Sleepful
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ki/kimai/package.nix b/pkgs/by-name/ki/kimai/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    # https://github.com/kimai/kimai/blob/main/.env.dist
> +    rm -rf ./.env
> +    touch ./.env
> +    echo -e 'DATABASE_URL=${databaseUrl}\n' >> ./.env
> +    echo -e 'MAILER_FROM=${mailerFrom}\n' >> ./.env
> +    echo -e 'MAILER_URL=${mailerUrl}\n' >> ./.env
> +    echo -e 'APP_SECRET=${appSecret}\n' >> ./.env
> +    echo -e 'CORS_ALLOW_ORIGIN=${corsAllowOrigin}\n' >> ./.env

These work fine in the `.env` file though :)
