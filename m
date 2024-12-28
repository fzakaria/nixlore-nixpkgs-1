From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] {luaPackages,vimPlugins}: update on 2024-12-28
Date: Sat, 28 Dec 2024 15:51:48 +0000
Message-ID: <368843.rc1898945062@nixpkgs.nixlore.dev>
In-Reply-To: <368843.patch.5059dc64cc8a@nixpkgs.nixlore.dev>
References: <368843@nixpkgs.nixlore.dev> <368843.patch.5059dc64cc8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368843#discussion_r1898945062
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -2221,6 +2217,11 @@ in
>      nvimRequireCheck = "nvim-navic";
>    };
>  
> +  nvim-notify = super.nvim-notify.overrideAttrs {
> +    # Optional fzf integration
> +    nvimSkipModule = "notify.integrations.fzf";

They added fzf integration support recently
