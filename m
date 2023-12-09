From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.harpoon: set correct branch for harpoon and add harpoon2
Date: Sat, 09 Dec 2023 17:27:56 +0000
Message-ID: <272574.rc1421496151@nixpkgs.nixlore.dev>
In-Reply-To: <272574.patch.42d91a3a06c8@nixpkgs.nixlore.dev>
References: <272574@nixpkgs.nixlore.dev> <272574.patch.42d91a3a06c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272574#discussion_r1421496151
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
> @@ -340,7 +340,8 @@ https://github.com/sjl/gundo.vim/,,
>  https://github.com/junegunn/gv.vim/,,
>  https://github.com/m4xshen/hardtime.nvim/,HEAD,
>  https://git.sr.ht/~sircmpwn/hare.vim,HEAD,
> -https://github.com/ThePrimeagen/harpoon/,,
> +https://github.com/ThePrimeagen/harpoon/,master,
> +https://github.com/ThePrimeagen/harpoon/,harpoon2,harpoon2

looks like harpoon2 also depends on plenary, could you add an override for that?
