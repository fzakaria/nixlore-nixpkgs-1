From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.codecompanion.nvim: init at 2024-10-09
Date: Tue, 17 Sep 2024 09:22:49 +0000
Message-ID: <334011.rc1762791533@nixpkgs.nixlore.dev>
In-Reply-To: <334011.patch.e2b00fcccce4@nixpkgs.nixlore.dev>
References: <334011@nixpkgs.nixlore.dev> <334011.patch.e2b00fcccce4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334011#discussion_r1762791533
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -341,6 +341,10 @@
>      src = "${nodePackages."@yaegassy/coc-nginx"}/lib/node_modules/@yaegassy/coc-nginx";
>    };
>  
> +  codecompanion-nvim = super.codecompanion-nvim.overrideAttrs {
> +    dependencies = with self; [ curl plenary-nvim nvim-treesitter ];

I would be surprised if this works, could you send a `nixpkgs-review` report?
