From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: write improved documentation for nixosOptionsDoc
Date: Thu, 14 Mar 2024 16:19:34 +0000
Message-ID: <295279.rc1525159670@nixpkgs.nixlore.dev>
In-Reply-To: <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
References: <295279@nixpkgs.nixlore.dev> <295279.patch.add1d2b6e045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/295279#discussion_r1525159670
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-options-doc/default.nix b/nixos/lib/make-options-doc/default.nix
> @@ -1,20 +1,109 @@
> [...]
> +
> +  Documentation rendered as AsciiDoc. This is useful for e.g. man pages.
> +
> +  > Note: NixOS uses this to build the man-pages available via `man configuration.nix` on every NixOS machine.
> +
> +  ## optionsNix
> +
> +  - Raw options as Nix attribute set, with the same schema as `optionsJSON`.

```suggestion
  All options as a Nix attribute set value, with the same schema as `optionsJSON`.
```
