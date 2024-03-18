From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.hardhat-nvim: add dependencies
Date: Mon, 18 Mar 2024 17:25:53 +0000
Message-ID: <296902.rc1528975041@nixpkgs.nixlore.dev>
In-Reply-To: <296902.patch.bd3d46a43c8a@nixpkgs.nixlore.dev>
References: <296902@nixpkgs.nixlore.dev> <296902.patch.bd3d46a43c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/296902#discussion_r1528975041
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -668,6 +668,10 @@
>      dependencies = with self; [ guard-collection ];
>    };
>  
> +  hardhat-nvim = super.hardhat-nvim.overrideAttrs {
> +    dependencies = with self; [ plenary-nvim ];

self.plenary-nvim would have been better
