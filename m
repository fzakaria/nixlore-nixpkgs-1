From: "JacoMalan1" <JacoMalan1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/monero: add `environmentFile` option
Date: Fri, 04 Jul 2025 07:07:59 +0000
Message-ID: <421759.rc2184585871@nixpkgs.nixlore.dev>
In-Reply-To: <421759.rc2183318926@nixpkgs.nixlore.dev>
References: <421759@nixpkgs.nixlore.dev> <421759.rc2183318926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421759#discussion_r2184585871
X-GitHub-Login: JacoMalan1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/monero.nix b/nixos/modules/services/networking/monero.nix
> @@ -212,6 +212,18 @@ in
> [...]
> +        description = ''
> +          Path to an EnvironmentFile for the monero service as defined in {manpage}`systemd.exec(5)`.
> +
> +          Secrets may be passed to the service by specifying placeholder variables in the Nix config
> +          and setting values in the environment file.
> +        '';
> +      };
> +

I added an example, don't know if it's sufficient, you can just resolve this if you are happy.
