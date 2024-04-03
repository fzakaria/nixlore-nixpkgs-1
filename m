From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimPlugins.nvim-nio: init at 2024-04-02
Date: Wed, 03 Apr 2024 21:20:16 +0000
Message-ID: <301342.rc1550513553@nixpkgs.nixlore.dev>
In-Reply-To: <301342.rc1550399817@nixpkgs.nixlore.dev>
References: <301342@nixpkgs.nixlore.dev> <301342.rc1550399817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301342#discussion_r1550513553
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -17117,5 +17117,17 @@ final: prev:
>      meta.homepage = "https://github.com/jhradilek/vim-snippets/";
>    };
>  
> +  nvim-nio = buildVimPlugin {

I added it manually.
So I removed the snippet and ran the script.
