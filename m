From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.render-markdown-nvim: remove unneeded nvim-treesitter dependency
Date: Tue, 24 Sep 2024 08:41:43 +0000
Message-ID: <344143.rc1772918786@nixpkgs.nixlore.dev>
In-Reply-To: <344143.rc1772908462@nixpkgs.nixlore.dev>
References: <344143@nixpkgs.nixlore.dev> <344143.rc1772908462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344143#discussion_r1772918786
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1501,11 +1501,6 @@ in
>      dependencies = with self; [ nvim-treesitter plenary-nvim ];
>    };
>  
> -  render-markdown-nvim = super.render-markdown-nvim.overrideAttrs {
> -    dependencies = with self; [ nvim-treesitter ];

I think that this wouldn't be enough to get the parsers "installed" properly.
