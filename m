From: "rkochar" <rkochar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-fold-cycle: init at 2020-05-11
Date: Tue, 01 Apr 2025 20:29:49 +0000
Message-ID: <395263.rc2023634465@nixpkgs.nixlore.dev>
In-Reply-To: <395263.rc2023586088@nixpkgs.nixlore.dev>
References: <395263@nixpkgs.nixlore.dev> <395263.rc2023586088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395263#discussion_r2023634465
X-GitHub-Login: rkochar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -21403,4 +21425,5 @@ final: prev: {
>      meta.hydraPlatforms = [ ];
>    };
>  
> +

I did not make these changes. I did `nix-shell -p vimPluginsUpdater --run 'vim-plugins-updater add "embear/vim-foldsearch"'` and this came out. I will fix it. (There might be a bug in the updater tool)
