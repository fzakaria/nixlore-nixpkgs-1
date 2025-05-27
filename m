From: "DashieTM" <DashieTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gh-nvim: init at 2025-01-21
Date: Tue, 27 May 2025 19:01:17 +0000
Message-ID: <411200.rc2109956662@nixpkgs.nixlore.dev>
In-Reply-To: <411200.rc2108332643@nixpkgs.nixlore.dev>
References: <411200@nixpkgs.nixlore.dev> <411200.rc2108332643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411200#discussion_r2109956662
X-GitHub-Login: DashieTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -5282,6 +5282,19 @@ final: prev: {
>      meta.hydraPlatforms = [ ];
>    };
>  
> +  gh-nvim = buildVimPlugin {
> +    pname = "gh-nvim";

No, but good to know about this script, thanks! (changed the pname to gh.nvim)
