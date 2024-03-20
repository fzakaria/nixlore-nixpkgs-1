From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Wed, 20 Mar 2024 06:08:58 +0000
Message-ID: <295279.rc1531545687@nixpkgs.nixlore.dev>
In-Reply-To: <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1531545687
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,20 +1,106 @@
> [...]
> +    pkgs.nixosOptionsDoc {
> +      inherit (eval) options;
>      }
> +  ```
> +
> +  ## Example: non-NixOS modules
> +
> +  `lib.evalModules` can also be used to evaluate non-NixOS modules.

"`nixosOptionsDoc` can also be used to document non-NixOS modules" maybe?
