From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-fold-cycle: init at 2020-05-11
Date: Tue, 01 Apr 2025 20:48:43 +0000
Message-ID: <395263.rc2023656961@nixpkgs.nixlore.dev>
In-Reply-To: <395263.rc2023586088@nixpkgs.nixlore.dev>
References: <395263@nixpkgs.nixlore.dev> <395263.rc2023586088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395263#discussion_r2023656961
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -21403,4 +21425,5 @@ final: prev: {
>      meta.hydraPlatforms = [ ];
>    };
>  
> +

Yeah the updater does this always, known issue
