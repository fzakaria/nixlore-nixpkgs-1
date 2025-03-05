From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.avante-nvim: add vimPlugins.img-clip-nvim dependency
Date: Wed, 05 Mar 2025 12:46:15 +0000
Message-ID: <387283.rc1981333896@nixpkgs.nixlore.dev>
In-Reply-To: <387283.patch.c2319bfe3010@nixpkgs.nixlore.dev>
References: <387283@nixpkgs.nixlore.dev> <387283.patch.c2319bfe3010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387283#discussion_r1981333896
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/avante-nvim/default.nix
> @@ -56,6 +56,7 @@ vimUtils.buildVimPlugin {
>      nui-nvim
>      nvim-treesitter
>      plenary-nvim
> +    img-clip-nvim

Can you preserve the alphabetical order please?
