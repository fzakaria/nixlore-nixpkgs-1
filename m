From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/virtualisation: additional configuration options
Date: Mon, 09 Dec 2024 16:42:53 +0000
Message-ID: <349537.rc1876325329@nixpkgs.nixlore.dev>
In-Reply-To: <349537.rc1874770190@nixpkgs.nixlore.dev>
References: <349537@nixpkgs.nixlore.dev> <349537.rc1874770190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349537#discussion_r1876325329
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/oci-containers.nix b/nixos/modules/virtualisation/oci-containers.nix
> @@ -247,192 +254,311 @@ let
> [...]
> +            Capabilities to drop from container
> +          '';
> +          example = literalExpression ''
> +            {
> +              SYS_ADMIN = true;
> +            {
> +          '';
> +        };

You know what, after reading #363574 I think I actually withdraw my objection.  That interface and option description make it quite understandable.
