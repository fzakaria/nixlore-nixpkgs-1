From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.gh-nvim: init at 2025-01-21
Date: Tue, 27 May 2025 06:51:28 +0000
Message-ID: <411200.rc2108332643@nixpkgs.nixlore.dev>
In-Reply-To: <411200.patch.6bd17384f1f2@nixpkgs.nixlore.dev>
References: <411200@nixpkgs.nixlore.dev> <411200.patch.6bd17384f1f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411200#discussion_r2108332643
X-GitHub-Login: GaetanLepage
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

Did you use `vimPluginsUpdater` to add it to the generated plugins?
I think that `pname` should have been `gh.nvim`.
