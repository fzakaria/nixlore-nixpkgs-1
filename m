From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.screenkey-nvim: init at 2.4.2
Date: Sat, 15 Feb 2025 15:23:22 +0000
Message-ID: <382003.rc1957137490@nixpkgs.nixlore.dev>
In-Reply-To: <382003.patch.bd64a15b5b0f@nixpkgs.nixlore.dev>
References: <382003@nixpkgs.nixlore.dev> <382003.patch.bd64a15b5b0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382003#discussion_r1957137490
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2824,6 +2825,10 @@ in
>      dependencies = [ self.plenary-nvim ];
>    };
>  
> +  screenkey-nvim = super.screenkey-nvim.overrideAttrs {
> +    dependencies = [ nerd-fonts.droid-sans-mono ];
> +  };
> +

```suggestion
```
