From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: add 'autoconfigure' setting
Date: Sun, 24 Nov 2024 15:29:47 +0000
Message-ID: <356271.rc1855475979@nixpkgs.nixlore.dev>
In-Reply-To: <356271.rc1855296876@nixpkgs.nixlore.dev>
References: <356271@nixpkgs.nixlore.dev> <356271.rc1855296876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356271#discussion_r1855475979
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
> @@ -80,7 +80,12 @@ let
>      sha256 = "1ykcvyx82nhdq167kbnpgwkgjib8ii7c92y3427v986n2s5lsskc";
>    };
>  
> -  # neovim-drv must be a wrapped neovim
> +  /* neovim-drv must be a wrapped neovim
> +    - exposes lua config in $luarcGeneric
> +    - exposes vim config in $vimrcGeneric
> +

I'll do this on next update ty
