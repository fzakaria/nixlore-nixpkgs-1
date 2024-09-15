From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.avante-nvim: init at 2024-09-14
Date: Sun, 15 Sep 2024 07:27:31 +0000
Message-ID: <341927.rc1759984067@nixpkgs.nixlore.dev>
In-Reply-To: <341927.patch.9cbf4aac144b@nixpkgs.nixlore.dev>
References: <341927@nixpkgs.nixlore.dev> <341927.patch.9cbf4aac144b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341927#discussion_r1759984067
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -154,6 +154,59 @@
> [...]
>    };
>  
> +  avante-nvim = let
> +    version = "0.0.2";
> +    src = fetchFromGitHub {
> +      owner = "yetone";
> +      repo = "avante.nvim";
> +      rev = "refs/tags/v${version}";

Maybe add an update script? Looks like this plugin is in rapid development, so I doubt you will remember to update it once in a while
