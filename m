From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.crate-nvim: 2025-02-07 -> 2025-02-20
Date: Mon, 24 Feb 2025 09:40:09 +0000
Message-ID: <384712.rc1967291841@nixpkgs.nixlore.dev>
In-Reply-To: <384712.rc1967288954@nixpkgs.nixlore.dev>
References: <384712@nixpkgs.nixlore.dev> <384712.rc1967288954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384712#discussion_r1967291841
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -3246,7 +3246,7 @@ final: prev:
>  
>    crates-nvim = buildVimPlugin {
>      pname = "crates.nvim";
> -    version = "2025-02-07";
> +    version = "0.6.0";
>      src = fetchFromGitHub {
>        owner = "saecki";
>        repo = "crates.nvim";

Just run `vim-plugins-updater update crates-nvim`
