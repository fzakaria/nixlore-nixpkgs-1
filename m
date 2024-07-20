From: "LilleAila" <LilleAila@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway-scratch: init at 0.2.1
Date: Sat, 20 Jul 2024 06:04:55 +0000
Message-ID: <328416.c2240943409@nixpkgs.nixlore.dev>
In-Reply-To: <328416@nixpkgs.nixlore.dev>
References: <328416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328416#issuecomment-2240943409
X-GitHub-Login: LilleAila
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ##### Reviewed points
> 
>     * [x]  package path fits guidelines
> 
>     * [x]  package name fits guidelines
> 
>     * [x]  package version fits guidelines
> 
>     * [ ]  package built
> 
>     * [ ]  executable tested
> 
>     * [x]  `meta.description` is set and fits guidelines
> 
>     * [x]  `meta.license` fits upstream license
> 
>     * [ ]  `meta.platforms` is set
> 
>     * [x]  `meta.maintainers` is set
> 
>     * [x]  `meta.mainProgram` is set, if applicable.
> 
>     * [x]  source is fetched using the appropriate function
> 
> 
> ##### Possible improvements
> 
> Add [automatic package updates](https://github.com/NixOS/nixpkgs/blob/1dcb998b7d19593c68ee3acd060d70ee7afe5367/pkgs/README.md#automatic-package-updates)
> 
> ```nix
> passthru.updateScript = nix-update-script { };
> ```
> 
> ##### Comments

Update script has been added, although i'm not sure whether or not it works with `cargoHash`.
