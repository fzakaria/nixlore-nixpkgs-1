From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: disallow packaging plugins that are already in luaPackages
Date: Sun, 26 Jan 2025 12:09:09 +0000
Message-ID: <376370.rc1929740335@nixpkgs.nixlore.dev>
In-Reply-To: <376370.rc1928696388@nixpkgs.nixlore.dev>
References: <376370@nixpkgs.nixlore.dev> <376370.rc1928696388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376370#discussion_r1929740335
X-GitHub-Login: PerchunPak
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

I tried adding orgmode to my config and it worked on this PR and on master
