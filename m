From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: inherit lua & node packages before overrides
Date: Mon, 17 Mar 2025 16:18:30 +0000
Message-ID: <390702.rc1999135560@nixpkgs.nixlore.dev>
In-Reply-To: <390702.rc1999118343@nixpkgs.nixlore.dev>
References: <390702@nixpkgs.nixlore.dev> <390702.rc1999118343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390702#discussion_r1999135560
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3988,101 +3994,6 @@ in
> [...]
> -        luaAttr = luaPackages.${name};
> -      };
> -  in
> -  lib.genAttrs luarocksPackageNames toVimPackage
> -)
> -// {
>  
>    rocks-nvim =

There are several others that are not sorted. I'd rather keep this PR's diff minimal and allow another PR to re-sort the file and/or introduce CI to enforce sorting.
