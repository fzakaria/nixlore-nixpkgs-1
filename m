From: "alisonjenkins" <alisonjenkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.tailwind-tools-nvim: init at 2024-09-15
Date: Mon, 16 Sep 2024 19:02:46 +0000
Message-ID: <342363.rc1761711469@nixpkgs.nixlore.dev>
In-Reply-To: <342363.rc1761696473@nixpkgs.nixlore.dev>
References: <342363@nixpkgs.nixlore.dev> <342363.rc1761696473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342363#discussion_r1761711469
X-GitHub-Login: alisonjenkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -17975,5 +17975,17 @@ final: prev:
>      meta.homepage = "https://github.com/jhradilek/vim-snippets/";
>    };
>  
> +  tailwind-tools-nvim = buildVimPlugin {
> +    pname = "tailwind-tools-nvim";
> +    version = "2024-09-16";

Me adjusting manually and making a typo, fixing.
