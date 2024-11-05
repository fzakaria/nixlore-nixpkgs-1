From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.aw-watcher-vim: init at 2023-10-09
Date: Tue, 05 Nov 2024 17:36:53 +0000
Message-ID: <321472.rc1829762885@nixpkgs.nixlore.dev>
In-Reply-To: <321472.rc1774641775@nixpkgs.nixlore.dev>
References: <321472@nixpkgs.nixlore.dev> <321472.rc1774641775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321472#discussion_r1829762885
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -162,6 +162,17 @@
>      ];
>    };
>  
> +  aw-watcher-vim = super.aw-watcher-vim.overrideAttrs {
> +    buildInputs = [ curl ];

@tsandrini have you tried to remove this line ?
