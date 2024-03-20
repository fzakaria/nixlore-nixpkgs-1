From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Wed, 20 Mar 2024 06:07:49 +0000
Message-ID: <295279.rc1531545048@nixpkgs.nixlore.dev>
In-Reply-To: <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1531545048
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,20 +1,106 @@
> [...]
> +
> +  deprecated since 23.11 and will be removed in 24.05.
> +
> +  ## optionsAsciiDoc
> +
> +  Documentation rendered as AsciiDoc. This is useful for e.g. man pages.
> +
> +  > Note: NixOS uses this to build the man-pages available via `man configuration.nix` on every NixOS machine.

Nit: "man pages", "every NixOS machine" is still wrong. Maybe just "to build the `configuration.nix` manual page"?
