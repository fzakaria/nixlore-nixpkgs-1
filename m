From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.remote-nvim-nvim: init at 2024-08-04
Date: Sun, 01 Dec 2024 03:21:44 +0000
Message-ID: <360621.rc1864717974@nixpkgs.nixlore.dev>
In-Reply-To: <360621.rc1864717579@nixpkgs.nixlore.dev>
References: <360621@nixpkgs.nixlore.dev> <360621.rc1864717579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360621#discussion_r1864717974
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2234,6 +2234,14 @@ in
> [...]
>    };
>  
> +  remote-nvim-nvim = super.remote-nvim-nvim.overrideAttrs {
> +    dependencies = with self; [
> +      nui-nvim
> +      plenary-nvim
> +    ];
> +    nvimSkipModule = "repro";

Not sure what you mean?
> It fails on #352277
>
> :Failed to require module: repro
https://github.com/user-attachments/assets/cb3e7b30-2910-42b1-8b35-37e37e1e99a5
