From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.markview-nvim: add nvim-web-devicons dependency
Date: Sat, 10 Aug 2024 13:52:27 +0000
Message-ID: <333587.rc1712645163@nixpkgs.nixlore.dev>
In-Reply-To: <333587.rc1712605771@nixpkgs.nixlore.dev>
References: <333587@nixpkgs.nixlore.dev> <333587.rc1712605771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333587#discussion_r1712645163
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1054,6 +1054,10 @@
>        '';
>      };
>  
> +  markview-nvim = super.markview-nvim.overrideAttrs {
> +    dependencies = with self; [ nvim-web-devicons];

Updated, sorry I didn't notice that.
