From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.avante-nvim: 2024-10-18 -> 2024-11-04
Date: Mon, 04 Nov 2024 09:41:15 +0000
Message-ID: <353494.rc1827446687@nixpkgs.nixlore.dev>
In-Reply-To: <353494.rc1827105413@nixpkgs.nixlore.dev>
References: <353494@nixpkgs.nixlore.dev> <353494.rc1827105413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353494#discussion_r1827446687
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

> do i understand correctly that now the plugin version will get updated during mass plugin updates?

Yes. When running the script though, `cargoHash` will have to be updated manually.
This would be surely caught when running `nixpkgs-review` so I am not too worried.
