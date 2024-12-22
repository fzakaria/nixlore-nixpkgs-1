From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.quicker-nvim: init at 2024-11-14
Date: Sun, 22 Dec 2024 22:02:57 +0000
Message-ID: <367424.rc1895072265@nixpkgs.nixlore.dev>
In-Reply-To: <367424.rc1895041045@nixpkgs.nixlore.dev>
References: <367424@nixpkgs.nixlore.dev> <367424.rc1895041045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367424#discussion_r1895072265
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2453,6 +2453,10 @@ in
>      ];
>    };
>  
> +  quicker-nvim = super.quicker-nvim.overrideAttrs {
> +    nvimRequireCheck = "quicker";
> +  };
> +

Yeah... should have just thrown it in master if we can do the neovim plugin rebuilds in master lol
