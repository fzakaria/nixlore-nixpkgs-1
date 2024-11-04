From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] postgresqlPackages.pg_net: 0.8.0 -> 0.11.0
Date: Mon, 04 Nov 2024 19:58:10 +0000
Message-ID: <353532.rc1828306918@nixpkgs.nixlore.dev>
In-Reply-To: <353532.rc1828207238@nixpkgs.nixlore.dev>
References: <353532@nixpkgs.nixlore.dev> <353532.rc1828207238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353532#discussion_r1828306918
X-GitHub-Login: Mic92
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

@wolfgangwalther we get notified. However if know there is one, we can manually fix it in staging/staging-next already with a merge. It's not that much more work actually, so it doesn't have to be staging.
