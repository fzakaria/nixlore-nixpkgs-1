From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Sat, 17 Aug 2024 01:23:03 +0000
Message-ID: <335277.rc1720510456@nixpkgs.nixlore.dev>
In-Reply-To: <335277.patch.7118909e8222@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.patch.7118909e8222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1720510456
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/unixtools.nix b/pkgs/top-level/unixtools.nix
> @@ -224,9 +224,9 @@ let
> [...]
>      };
>      xxd = {
> -      linux = pkgs.vim.xxd;
> -      darwin = pkgs.vim.xxd;
> -      freebsd = pkgs.vim.xxd;
> +      linux = pkgs.tinyxxd.xxd;
> +      darwin = pkgs.tinyxxd.xxd;
> +      freebsd = pkgs.tinyxxd.xxd;

@rhelmot Could you check that this builds and runs on FreeBSD? (Thanks for all your work on NixBSD; I really want to try it out sometime.)
