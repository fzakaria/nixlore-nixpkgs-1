From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpq: fix pg_config --libdir
Date: Sun, 16 Feb 2025 10:46:16 +0000
Message-ID: <382380.rc1957296033@nixpkgs.nixlore.dev>
In-Reply-To: <382380.rc1957192999@nixpkgs.nixlore.dev>
References: <382380@nixpkgs.nixlore.dev> <382380.rc1957192999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382380#discussion_r1957296033
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/libpq.nix b/pkgs/servers/sql/postgresql/libpq.nix
> @@ -12,6 +12,7 @@
>    # build dependencies
>    bison,
>    flex,
> +  makeWrapper,

> Also, why do you use `makeWrapper` instead of `makeBinaryWrapper` ?

Here? Just because `generic.nix` does the same.
