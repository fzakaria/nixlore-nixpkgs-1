From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.kanagawa-paper-nvim: init at 2025-04-27
Date: Fri, 02 May 2025 16:09:41 +0000
Message-ID: <403656.rc2071840673@nixpkgs.nixlore.dev>
In-Reply-To: <403656.patch.154f79b231b3@nixpkgs.nixlore.dev>
References: <403656@nixpkgs.nixlore.dev> <403656.patch.154f79b231b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403656#discussion_r2071840673
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
> @@ -1457,6 +1457,12 @@ in
>      passthru.python3Dependencies = ps: [ ps.jupytext ];
>    };
>  
> +  kanagawa-paper-nvim = super.kanagawa-paper-nvim.overrideAttrs {
> +    nvimSkipModules = [
> +      "wezterm.theme_switcher"

```suggestion
      # <Insert reason why we skip this module>"
      "wezterm.theme_switcher"
```
