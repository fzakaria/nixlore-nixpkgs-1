From: "jolars" <jolars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-trevJ-lua: init at 2024-12-23
Date: Thu, 02 Jan 2025 21:42:27 +0000
Message-ID: <370384.rc1901285464@nixpkgs.nixlore.dev>
In-Reply-To: <370384.rc1901280209@nixpkgs.nixlore.dev>
References: <370384@nixpkgs.nixlore.dev> <370384.rc1901280209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370384#discussion_r1901285464
X-GitHub-Login: jolars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2308,6 +2308,11 @@ in
>      dependencies = [ self.nvim-treesitter ];
>    };
>  
> +  nvim-trevJ-lua = super.nvim-trevJ-lua.overrideAttrs {
> +    dependencies = [ self.nvim-treesitter ];

Hm, are you sure? I was getting a build error from some treesitter-something.so file before I added this to
my local configuration.
