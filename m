From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-nerdfont-nvim: init at 2025-02-06
Date: Wed, 12 Mar 2025 21:59:37 +0000
Message-ID: <389301.rc1992356424@nixpkgs.nixlore.dev>
In-Reply-To: <389301.patch.73619328fdcd@nixpkgs.nixlore.dev>
References: <389301@nixpkgs.nixlore.dev> <389301.patch.73619328fdcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389301#discussion_r1992356424
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1514,6 +1514,19 @@ final: prev:
>      meta.hydraPlatforms = [ ];
>    };
>  
> +  blink-nerdfont-nvim = buildVimPlugin {
> +    pname = "blink-nerdfont.nvim";
> +    version = "2025-02-06";

```suggestion
    version = "0-unstable-2025-02-06";
```
