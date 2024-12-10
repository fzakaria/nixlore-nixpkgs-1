From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authentik: 2024.6.4 -> 2024.12.1
Date: Tue, 10 Dec 2024 14:47:12 +0000
Message-ID: <363930.rc1878237253@nixpkgs.nixlore.dev>
In-Reply-To: <363930.patch.3702cc6c6be8@nixpkgs.nixlore.dev>
References: <363930@nixpkgs.nixlore.dev> <363930.patch.3702cc6c6be8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363930#discussion_r1878237253
X-GitHub-Login: rissson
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

In 2024.10, we depend on [python-kadmin](https://github.com/authentik-community/python-kadmin.git), which we're replacing with python-kadmin-rs in 2024.12
