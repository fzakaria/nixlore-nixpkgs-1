From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: disallow packaging plugins that are already in luaPackages
Date: Fri, 24 Jan 2025 14:20:00 +0000
Message-ID: <376370.rc1928754554@nixpkgs.nixlore.dev>
In-Reply-To: <376370.rc1928696388@nixpkgs.nixlore.dev>
References: <376370@nixpkgs.nixlore.dev> <376370.rc1928696388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376370#discussion_r1928754554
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

Hmm it doesn't work on unstable for me either, though with different error

Unsure what to do with this one

>  We need to test these instead of just assuming the functionality works because of differences between the sets in how they work

Assuming that latest commit works as well as stable release is also not correct
