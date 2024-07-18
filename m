From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] regreet: add options for controlling theming
Date: Thu, 18 Jul 2024 10:22:33 +0000
Message-ID: <328130.rc1682597916@nixpkgs.nixlore.dev>
In-Reply-To: <328130.patch.ab65220a1af2@nixpkgs.nixlore.dev>
References: <328130@nixpkgs.nixlore.dev> <328130.patch.ab65220a1af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328130#discussion_r1682597916
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/regreet.nix b/nixos/modules/programs/regreet.nix
> @@ -58,9 +58,100 @@ in
> [...]
> +        description = ''
> +          The package that provides the font given in the name option.
> +        '';
> +      };
> +
> +      name = lib.mkOption {
> +        type = lib.types.str;
> +        default = "Cantarell 16";

Perhaps this should be 2 options, `name` and `size`?
