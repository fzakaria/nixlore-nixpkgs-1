From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] formats.kdl: init
Date: Sun, 06 Jul 2025 02:55:17 +0000
Message-ID: <412029.rc2187917825@nixpkgs.nixlore.dev>
In-Reply-To: <412029.patch.e41739278171@nixpkgs.nixlore.dev>
References: <412029@nixpkgs.nixlore.dev> <412029.patch.e41739278171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412029#discussion_r2187917825
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/settings-options.section.md b/nixos/doc/manual/development/settings-options.section.md
> @@ -364,6 +364,67 @@ have a predefined type and string generator already declared under
> [...]
>      attributes `type` and `generate` as specified [below](#pkgs-formats-result).
>  
> +`pkgs.formats.kdl` { `version` }
> +
> +:   A function taking a KDL version (`version == 1 || version == 2`)
> +    and returning a set with [KDL](https://kdl.dev/)-specific attributes `type`,
> +    `lib` and `generate` as specified [below](#pkgs-formats-result).
> +

We don't mention `generate` takes a list of "KDL nodes" (and what is it) here. It would be confusing if people try to build a single node with it.
