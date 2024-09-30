From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.equinusocio.vsc-material-theme: 34.3.1 -> 34.7.5
Date: Mon, 30 Sep 2024 23:19:38 +0000
Message-ID: <345369.rc1781901569@nixpkgs.nixlore.dev>
In-Reply-To: <345369.patch.85373012cded@nixpkgs.nixlore.dev>
References: <345369@nixpkgs.nixlore.dev> <345369.patch.85373012cded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/345369#discussion_r1781901569
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/equinusocio.vsc-material-theme/default.nix b/pkgs/applications/editors/vscode/extensions/equinusocio.vsc-material-theme/default.nix
> @@ -4,22 +4,15 @@ vscode-utils.buildVscodeMarketplaceExtension {
> [...]
> -
>    meta = with lib; {
>      changelog = "https://marketplace.visualstudio.com/items/Equinusocio.vsc-material-theme/changelog";
>      description = "Most epic theme now for Visual Studio Code";
>      downloadPage = "https://marketplace.visualstudio.com/items?itemName=Equinusocio.vsc-material-theme";
> -    homepage = "https://github.com/material-theme/vsc-material-theme";
> -    license = licenses.asl20;
> +    homepage = "https://www.material-theme.dev/";

```suggestion
    homepage = "https://www.material-theme.dev/";
    license = licenses.unfree;
```
