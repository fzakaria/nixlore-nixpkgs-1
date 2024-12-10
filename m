From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] authentik: 2024.6.4 -> 2024.12.1
Date: Tue, 10 Dec 2024 14:48:34 +0000
Message-ID: <363930.rc1878239501@nixpkgs.nixlore.dev>
In-Reply-To: <363930.rc1878237253@nixpkgs.nixlore.dev>
References: <363930@nixpkgs.nixlore.dev> <363930.rc1878237253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363930#discussion_r1878239501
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

right, I was wondering if I did a mistake. I would say let's wait for 2024.12 and I will update this PR then
