From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.render-markdown-nvim: remove unneeded nvim-treesitter dependency
Date: Mon, 14 Oct 2024 12:30:32 +0000
Message-ID: <344143.rc1799416316@nixpkgs.nixlore.dev>
In-Reply-To: <344143.rc1772908462@nixpkgs.nixlore.dev>
References: <344143@nixpkgs.nixlore.dev> <344143.rc1772908462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344143#discussion_r1799416316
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

Oh, I didn't know.
