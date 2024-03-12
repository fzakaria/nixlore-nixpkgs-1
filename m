From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Tue, 12 Mar 2024 12:48:22 +0000
Message-ID: <295279.rc1521406501@nixpkgs.nixlore.dev>
In-Reply-To: <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1521406501
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,19 +1,87 @@
> [...]
> +
> +  ## NixOS modules
> +
> +  > Note:
> +  >
> +  > The file `/nixos/lib/eval-config.nix` takes care to evaluate a NixOS configuration with the necessary customization options.
> +  >
> +  > It is just an opinionated way to evaluate a nix module.

And you definitely can't handwave "necessary customization options" away only to immediately follow it up with a "just".
