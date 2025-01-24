From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: disallow packaging plugins that are already in luaPackages
Date: Fri, 24 Jan 2025 14:54:56 +0000
Message-ID: <376370.rc1928818494@nixpkgs.nixlore.dev>
In-Reply-To: <376370.rc1928696388@nixpkgs.nixlore.dev>
References: <376370@nixpkgs.nixlore.dev> <376370.rc1928696388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376370#discussion_r1928818494
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3961,3 +3919,37 @@ in
> [...]
> +      "lzn-auto-require"
> +      "middleclass"
> +      "neorg"
> +      "neotest"
> +      "nui-nvim"
> +      "nvim-cmp"
> +      "nvim-nio"
> +      "orgmode"

> Hmm it doesn't work on unstable for me either, though with different error
> 
> Unsure what to do with this one

I dont use orgmode so I asked someone to test and @mrcjkb tested the change. I forgot the change came from a PR about it possibly not working already on master... :S
