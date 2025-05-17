From: "FKouhai" <FKouhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.yaml-schema-detect-nvim: init at 2025-05-15
Date: Sat, 17 May 2025 19:48:04 +0000
Message-ID: <408061.rc2094197122@nixpkgs.nixlore.dev>
In-Reply-To: <408061.rc2094197041@nixpkgs.nixlore.dev>
References: <408061@nixpkgs.nixlore.dev> <408061.rc2094197041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408061#discussion_r2094197122
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -3953,6 +3953,13 @@ in
> [...]
>    };
>  
> +  yaml-schema-detect-nvim = super.yaml-schema-detect-nvim.overrideAttrs {
> +  dependencies = with self;[
> +    plenary-nvim
> +    nvim-lspconfig
> +    ];
> +  };

I missed that while resolving the merge conflicts, thanks :)
