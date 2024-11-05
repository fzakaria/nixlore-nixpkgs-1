From: "samrose" <samrose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.pg_net: 0.8.0 -> 0.11.0
Date: Tue, 05 Nov 2024 00:37:59 +0000
Message-ID: <353532.rc1828574880@nixpkgs.nixlore.dev>
In-Reply-To: <353532.rc1828207238@nixpkgs.nixlore.dev>
References: <353532@nixpkgs.nixlore.dev> <353532.rc1828207238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353532#discussion_r1828574880
X-GitHub-Login: samrose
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

There is a check criteria that will fail a PR if you don't apply this `nixfmt` to the PR for what it's worth.

I'll leave this as it is based on comment from @Mic92 if that works?
