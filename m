From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: init
Date: Mon, 30 Oct 2023 11:52:28 +0000
Message-ID: <264331.rc1376077810@nixpkgs.nixlore.dev>
In-Reply-To: <264331.rc1376049816@nixpkgs.nixlore.dev>
References: <264331@nixpkgs.nixlore.dev> <264331.rc1376049816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/264331#discussion_r1376077810
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -0,0 +1,325 @@
> [...]
> +    userPrefix = mkOption {
> +      type = types.str;
> +      default = "guixbuilder";
> +      example = "guixbuilder";
> +      description = ''
> +        The name prefix for the Guix build user pool.
> +      '';
> +    };

Now that I think about it, yeah. `guixbuilder` is pretty specific anyways.
