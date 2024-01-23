From: "Nanotwerp" <Nanotwerp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/corectrl: add package option
Date: Tue, 23 Jan 2024 03:02:09 +0000
Message-ID: <283059.rc1462671584@nixpkgs.nixlore.dev>
In-Reply-To: <283059.rc1462669623@nixpkgs.nixlore.dev>
References: <283059@nixpkgs.nixlore.dev> <283059.rc1462669623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283059#discussion_r1462671584
X-GitHub-Login: Nanotwerp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/corectrl.nix b/nixos/modules/hardware/corectrl.nix
> @@ -12,6 +12,16 @@ in
> [...]
> +      type = types.package;
> +      default = pkgs.corectrl;
> +      description = lib.mdDoc ''
> +        The `corectrl` derivation to use. Useful for
> +        overriding the configuration options used
> +        for the package.
> +      '';
> +    };

Done, thank you! I didn't know there was a shorthand function. That's so convenient!
