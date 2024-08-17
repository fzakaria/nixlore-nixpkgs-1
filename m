From: "rhelmot" <rhelmot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tinyxxd: init at 1.3.5, use as default xxd
Date: Sat, 17 Aug 2024 03:46:12 +0000
Message-ID: <335277.rc1720595051@nixpkgs.nixlore.dev>
In-Reply-To: <335277.rc1720510456@nixpkgs.nixlore.dev>
References: <335277@nixpkgs.nixlore.dev> <335277.rc1720510456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335277#discussion_r1720595051
X-GitHub-Login: rhelmot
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

It works!
