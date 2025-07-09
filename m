From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/modules: add nominatim module and test
Date: Wed, 09 Jul 2025 14:08:13 +0000
Message-ID: <420050.rc2195136086@nixpkgs.nixlore.dev>
In-Reply-To: <420050.rc2194920392@nixpkgs.nixlore.dev>
References: <420050@nixpkgs.nixlore.dev> <420050.rc2194920392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420050#discussion_r2195136086
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nominatim.nix b/nixos/tests/nominatim.nix
> @@ -0,0 +1,189 @@
> [...]
> +
> +
> +    # Test api host
> +    # Set DB password to allow connection for api host
> +    nominatim.succeed("""
> +      sudo -u postgres \
> +        psql --command "ALTER ROLE \\"nominatim-api\\" WITH PASSWORD 'password';"
> +    """)

Good point.
