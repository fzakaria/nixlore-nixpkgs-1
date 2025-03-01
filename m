From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/glitchtip: init module
Date: Sat, 01 Mar 2025 16:11:21 +0000
Message-ID: <386013.rc1976444115@nixpkgs.nixlore.dev>
In-Reply-To: <386013.rc1976404593@nixpkgs.nixlore.dev>
References: <386013@nixpkgs.nixlore.dev> <386013.rc1976404593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386013#discussion_r1976444115
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dj-stripe/default.nix b/pkgs/development/python-modules/dj-stripe/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    stripe
> +  ];
> +
> +  passthru.optional-dependencies = {
> +    mysql = [ mysqlclient ];
> +    postgres = [ psycopg2 ];
> +  };
> +

Testing this would require setting up a full django environment
