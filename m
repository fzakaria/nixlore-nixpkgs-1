From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.remote-nvim-nvim: init at 2024-08-04
Date: Sun, 01 Dec 2024 14:47:07 +0000
Message-ID: <360621.rc1864917816@nixpkgs.nixlore.dev>
In-Reply-To: <360621.rc1864717579@nixpkgs.nixlore.dev>
References: <360621@nixpkgs.nixlore.dev> <360621.rc1864717579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360621#discussion_r1864917816
X-GitHub-Login: PerchunPak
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

Oh, sorry, confused this with `nvimRequireCheck`
