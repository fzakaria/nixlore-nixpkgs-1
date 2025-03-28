From: "steve-chavez" <steve-chavez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgrest: init module
Date: Fri, 28 Mar 2025 17:50:03 +0000
Message-ID: <394041.rc2019096865@nixpkgs.nixlore.dev>
In-Reply-To: <394041.patch.064432a51969@nixpkgs.nixlore.dev>
References: <394041@nixpkgs.nixlore.dev> <394041.patch.064432a51969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394041#discussion_r2019096865
X-GitHub-Login: steve-chavez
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

Noob question if you don't mind me asking.

I've understood specialisations as OSes parametrizable at boot time ([ref](https://www.tweag.io/blog/2022-08-18-nixos-specialisations/)) but can't find anything about `specialisation.withSecrets`, what does it do?
