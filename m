From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.blink-cmp-conventional-commits: init at 2025-02-18
Date: Wed, 12 Mar 2025 22:03:12 +0000
Message-ID: <389302.rc1992359592@nixpkgs.nixlore.dev>
In-Reply-To: <389302.patch.ac4d5df015a5@nixpkgs.nixlore.dev>
References: <389302@nixpkgs.nixlore.dev> <389302.patch.ac4d5df015a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389302#discussion_r1992359592
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
> @@ -1423,6 +1423,19 @@ final: prev:
>      meta.hydraPlatforms = [ ];
>    };
>  
> +  blink-cmp-conventional-commits = buildVimPlugin {
> +    pname = "blink-cmp-conventional-commits";
> +    version = "2025-02-18";

```suggestion
    version = "0-unstable-2025-02-18";
```
