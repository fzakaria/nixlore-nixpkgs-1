From: "pathob" <pathob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authentik: 2024.6.4 -> 2024.12.1
Date: Mon, 16 Dec 2024 10:01:00 +0000
Message-ID: <363930.rc1886525128@nixpkgs.nixlore.dev>
In-Reply-To: <363930.rc1878237253@nixpkgs.nixlore.dev>
References: <363930@nixpkgs.nixlore.dev> <363930.rc1878237253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363930#discussion_r1886525128
X-GitHub-Login: pathob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/authentik/package.nix b/pkgs/by-name/au/authentik/package.nix
> @@ -186,76 +182,87 @@ let
> [...]
> +            packaging
> +            paramiko
> +            psycopg
> +            pydantic
> +            pydantic-scim
> +            pyjwt
> +            pyrad
> +            python-kadmin-rs

Hi @jvanbruegge thanks for your effort in upgrading this package! But wouldn't it make sense to upgrade the package to 2024.10.5 as soon as possible and upgrade to 2024.12 whenever it actually arrives?
