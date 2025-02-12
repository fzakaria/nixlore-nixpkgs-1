From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/reposilite: init module
Date: Wed, 12 Feb 2025 16:47:45 +0000
Message-ID: <381197.rc1953044780@nixpkgs.nixlore.dev>
In-Reply-To: <381197.patch.dfaad22261b3@nixpkgs.nixlore.dev>
References: <381197@nixpkgs.nixlore.dev> <381197.patch.dfaad22261b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381197#discussion_r1953044780
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/reposilite.nix b/nixos/modules/services/web-apps/reposilite.nix
> @@ -0,0 +1,418 @@
> [...]
> +      description = ''
> +        List of plugins to add to Reposilite.
> +      '';
> +      default = [ ];
> +      example = "with reposilitePlugins; [ checksum groovy ]";
> +    };
> +
> +    database = {

It'd be nice to make this a submodule
