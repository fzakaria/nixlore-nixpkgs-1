From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.avante-nvim: 2024-10-18 -> 2024-11-04
Date: Mon, 04 Nov 2024 07:21:46 +0000
Message-ID: <353494.rc1827277057@nixpkgs.nixlore.dev>
In-Reply-To: <353494.rc1827105413@nixpkgs.nixlore.dev>
References: <353494@nixpkgs.nixlore.dev> <353494.rc1827105413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353494#discussion_r1827277057
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -163,14 +163,71 @@ in
> [...]
> -    dependencies = with self; [
> -      dressing-nvim
> -      nui-nvim
> -      nvim-treesitter
> -      plenary-nvim
> -    ];
> -  };
> +  avante-nvim =

> @ttrei, could you go ahead and modify `vim-plugin-names`, `generated.nix` and `overrides.nix` accordingly ?

Here is a proposition: https://github.com/NixOS/nixpkgs/commit/4a7dfbd96f53a57c3f1fc5875911a9fc8c562125
If everything looks good to you, just pick the changes and update your branch.
