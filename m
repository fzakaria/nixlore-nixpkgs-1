From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opengamepadui: init at 0.35.7
Date: Sat, 28 Dec 2024 00:53:48 +0000
Message-ID: <368017.rc1898767353@nixpkgs.nixlore.dev>
In-Reply-To: <368017.rc1898284550@nixpkgs.nixlore.dev>
References: <368017@nixpkgs.nixlore.dev> <368017.rc1898284550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368017#discussion_r1898767353
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/opengamepadui.nix b/nixos/modules/programs/opengamepadui.nix
> @@ -0,0 +1,268 @@
> [...]
> +      description = ''
> +        Additional packages to add to the OpenGamepadUI environment.
> +      '';
> +    };
> +
> +    fontPackages = lib.mkOption {
> +      type = lib.types.listOf lib.types.package;
> +      # `fonts.packages` is a list of paths now, filter out which are not packages

The type is already `listOf package` which means that the check shouldn't be necessary
