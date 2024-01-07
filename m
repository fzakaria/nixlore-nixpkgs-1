From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] convert elisp packages to melpaBuild
Date: Sun, 07 Jan 2024 23:21:03 +0000
Message-ID: <279195.rc1444091551@nixpkgs.nixlore.dev>
In-Reply-To: <279195.patch.3f49d3a66188@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev> <279195.patch.3f49d3a66188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195#discussion_r1444091551
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
> @@ -1,24 +1,43 @@
> [...]
>  }:
>  
> -trivialBuild {
> +let
>    pname = "sunrise-commander";
> -  version = "unstable=2021-09-27";
> +  ename = "sunrise";
> +  version = "20210924.1620";

`24` is probably wrong because it should be within `[27-1, 27+1]`.
