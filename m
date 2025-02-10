From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPluginsUpdater: rewrite to use nupd
Date: Mon, 10 Feb 2025 09:24:12 +0000
Message-ID: <380691.rc1948697758@nixpkgs.nixlore.dev>
In-Reply-To: <380691.rc1948167790@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev> <380691.rc1948167790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691#discussion_r1948697758
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
> @@ -70,6 +70,7 @@ mapAliases (
>      echodoc = echodoc-vim;
>      eighties = vim-eighties;
>      extradite = vim-extradite;
> +    feline-nvim = throw "feline.nvim has been removed: upstream deleted repository. Consider using lualine"; # Added 2025-02-09

done, I hope the git history is atomic enough. Please let me know if you have some improvements
