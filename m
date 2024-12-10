From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authentik: 2024.6.4 -> 2024.12.1
Date: Tue, 10 Dec 2024 14:51:11 +0000
Message-ID: <363930.rc1878244394@nixpkgs.nixlore.dev>
In-Reply-To: <363930.rc1878237253@nixpkgs.nixlore.dev>
References: <363930@nixpkgs.nixlore.dev> <363930.rc1878237253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363930#discussion_r1878244394
X-GitHub-Login: jvanbruegge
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

`pkgs.krb5` is a depdency of `python-kadmin-rs` so it should already be included, right?
