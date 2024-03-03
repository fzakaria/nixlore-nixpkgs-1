From: "hmajid2301" <hmajid2301@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.windows-nvim: update overrides
Date: Sun, 03 Mar 2024 10:23:13 +0000
Message-ID: <292970.rc1510232430@nixpkgs.nixlore.dev>
In-Reply-To: <292970.rc1510230406@nixpkgs.nixlore.dev>
References: <292970@nixpkgs.nixlore.dev> <292970.rc1510230406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/292970#discussion_r1510232430
X-GitHub-Login: hmajid2301
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1774,6 +1774,10 @@
>      dependencies = with self; [ vimwiki fzf-vim ];
>    };
>  
> +  windows-nvim = super.windows-nvim.overrideAttrs {
> +    dependencies = with self; [ luajitPackages.middleclass animation-nvim ];

ahh okay cool i wasn't sure which one to use :sweat: thanks, made the change hope thats what you were expecting ?
