From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/gotenberg: init
Date: Thu, 11 Jul 2024 21:27:08 +0000
Message-ID: <326372.rc1674713139@nixpkgs.nixlore.dev>
In-Reply-To: <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
References: <326372@nixpkgs.nixlore.dev> <326372.patch.a24fa6098df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/326372#discussion_r1674713139
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gotenberg.nix b/nixos/modules/services/misc/gotenberg.nix
> @@ -0,0 +1,224 @@
> [...]
> +        message = ''
> +          When enabling HTTP Basic Authentication with `services.gotenberg.enableBasicAuth`,
> +          you must provide an environment file(via `services.gotenberg.environmentFile`) with the appropriate environment variables set in it!
> +
> +          See `services.gotenberg.enableBasicAuth` for the names of those variables!
> +        '';
> +      }
> +    ];

im a bit iffy on this assertion. i understand why it's there (as to discourage leaking secrets), but i haven't seen this in many other modules...

i'd welcome it nonetheless, but i think some others commenting on it would be nice
