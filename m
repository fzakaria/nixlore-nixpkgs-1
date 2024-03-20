From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Wed, 20 Mar 2024 06:57:44 +0000
Message-ID: <295279.rc1531582200@nixpkgs.nixlore.dev>
In-Reply-To: <295279.rc1531545181@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.rc1531545181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1531582200
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,20 +1,106 @@
> [...]
> +
> +  Documentation rendered as AsciiDoc. This is useful for e.g. man pages.
> +
> +  > Note: NixOS uses this to build the man-pages available via `man configuration.nix` on every NixOS machine.
> +
> +  ## optionsNix
> +
> +  All options as a Nix attribute set value, with the same schema as `optionsJSON`.

@infinisil requested to change this. Had it in the form you requested before.
