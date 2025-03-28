From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Fri, 28 Mar 2025 18:07:44 +0000
Message-ID: <394041.rc2019119365@nixpkgs.nixlore.dev>
In-Reply-To: <394041.rc2019096865@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.rc2019096865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019119365
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/postgrest.nix b/nixos/tests/postgrest.nix
> @@ -0,0 +1,86 @@
> [...]
> +          jwtSecretFile = "/run/secrets/jwt.secret";
> +          settings.db-uri.host = "localhost";
> +          settings.db-uri.user = "postgrest_with_password";
> +          settings.server-port = 3000;
> +          settings.server-unix-socket = null;
> +        };
> +      };
> +    };

> I've understood specialisations

I have not at all, yet - just copied this from some other test :D

> but can't find anything about specialisation.withSecrets, what does it do?

`withSecrets` is just the *name* of the specialisation here. I called it that way, because I set the secret options now.
