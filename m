From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pghero: init at 3.5.0
Date: Sat, 30 Mar 2024 12:18:58 +0000
Message-ID: <269460.rc1545325257@nixpkgs.nixlore.dev>
In-Reply-To: <269460.patch.a5499ee53569@nixpkgs.nixlore.dev>
References: <269460@nixpkgs.nixlore.dev> <269460.patch.a5499ee53569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/269460#discussion_r1545325257
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/pghero.nix b/nixos/modules/services/misc/pghero.nix
> @@ -0,0 +1,138 @@
> [...]
> +        PgHero configuration. Refer to the [PgHero documentation] for more
> +        details.
> +
> +        [PgHero documentation]: https://github.com/ankane/pghero/blob/master/guides/Linux.md#multiple-databases
> +      '';
> +    };
> +
> +    environment = lib.mkOption {

Isn't there quite some overlap between args, settings and envs?
