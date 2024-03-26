From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.jupytext-nvim: init at 2024-01-24
Date: Tue, 26 Mar 2024 22:05:02 +0000
Message-ID: <298369.rc1540164763@nixpkgs.nixlore.dev>
In-Reply-To: <298369.patch.801a6c0f2554@nixpkgs.nixlore.dev>
References: <298369@nixpkgs.nixlore.dev> <298369.patch.801a6c0f2554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298369#discussion_r1540164763
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -744,6 +744,10 @@
>      dependencies = with self; [ lush-nvim ];
>    };
>  
> +  jupytext-nvim = super.jupytext-nvim.overrideAttrs {
> +    passthru.python3Dependencies = ps: with ps; [ jupytext ];

ps.jupytext more efficient :p
