From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixfmt-tree: refactor impl to use `treefmt.withConfig`
Date: Wed, 19 Mar 2025 21:27:03 +0000
Message-ID: <391319.rc2004330825@nixpkgs.nixlore.dev>
In-Reply-To: <391319.patch.a1bf64c7a50c@nixpkgs.nixlore.dev>
References: <391319@nixpkgs.nixlore.dev> <391319.patch.a1bf64c7a50c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391319#discussion_r2004330825
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixfmt-tree/package.nix b/pkgs/by-name/ni/nixfmt-tree/package.nix
> @@ -62,7 +80,7 @@ buildEnv {
>          ```
>  
>          You can then also use `treefmt` in a pre-commit/pre-push [Git hook](https://git-scm.com/docs/githooks)
> -        and `nixfmt` with your editors format-on-save feature.
> +        and with your editor's format-on-save feature.

Yeah so this was the original motivation for including the formatter binaries as well, but as explained in the last formatting team meeting, people should be using treefmt even for format-on-save, because treefmt knows about the options you format the codebase with :)
