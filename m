From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: add missing dependencies
Date: Tue, 26 Nov 2024 14:59:37 +0000
Message-ID: <359307.rc1858705926@nixpkgs.nixlore.dev>
In-Reply-To: <359307.patch.567a36cf623e@nixpkgs.nixlore.dev>
References: <359307@nixpkgs.nixlore.dev> <359307.patch.567a36cf623e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359307#discussion_r1858705926
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3136,6 +3392,10 @@ in
>      };
>    };
>  
> +  zenbones-nvim = super.zenbones-nvim.overrideAttrs {
> +    dependencies = with self; [ lush-nvim ];

is lush a real dependency or was it used to generate the colorschme ? I dont know how it works.
