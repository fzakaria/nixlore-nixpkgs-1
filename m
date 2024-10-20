From: "azuwis" <azuwis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.hunk-nvim: Add missing `nui-nvim` dependency
Date: Sun, 20 Oct 2024 09:07:33 +0000
Message-ID: <349817.rc1807736703@nixpkgs.nixlore.dev>
In-Reply-To: <349817.rc1807476329@nixpkgs.nixlore.dev>
References: <349817@nixpkgs.nixlore.dev> <349817.rc1807476329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349817#discussion_r1807736703
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1112,6 +1112,10 @@ in
>      };
>    };
>  
> +  hunk-nvim = super.hunk-nvim.overrideAttrs {
> +    dependencies = with self; [ nui-nvim ];

Done
