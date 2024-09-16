From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.tailwind-tools-nvim: init at 2024-09-15
Date: Mon, 16 Sep 2024 18:56:44 +0000
Message-ID: <342363.rc1761696473@nixpkgs.nixlore.dev>
In-Reply-To: <342363.patch.5f2fe084180e@nixpkgs.nixlore.dev>
References: <342363@nixpkgs.nixlore.dev> <342363.patch.5f2fe084180e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342363#discussion_r1761696473
X-GitHub-Login: khaneliman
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

Is this what was generated? Looks like the commit is from 9/15 https://github.com/luckasRanarison/tailwind-tools.nvim/commit/41e901e7b4470082b5388b8385249632642c2510 (I don't know how much this really matters, though)
