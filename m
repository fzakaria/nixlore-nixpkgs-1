From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.pg_net: 0.8.0 -> 0.11.0
Date: Mon, 04 Nov 2024 18:34:59 +0000
Message-ID: <353532.rc1828207238@nixpkgs.nixlore.dev>
In-Reply-To: <353532.patch.936ea0450d18@nixpkgs.nixlore.dev>
References: <353532@nixpkgs.nixlore.dev> <353532.patch.936ea0450d18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353532#discussion_r1828207238
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/pg_net.nix b/pkgs/servers/sql/postgresql/ext/pg_net.nix
> @@ -1,16 +1,25 @@
> [...]
>    pname = "pg_net";
>    version = "0.11.0";
>  
> -  buildInputs = [ curl postgresql ];
> +  buildInputs = [
> +    curl
> +    postgresql
> +  ];

This will very likely cause a merge conflict with #344039, which is on staging already. I have no idea what happens on those merge conflicts with the auto merge.

You might want to target this PR at staging, so we're on the safe side.
