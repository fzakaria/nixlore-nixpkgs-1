From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.jackmacwindows.craftos-pc: init at 1.2.2
Date: Thu, 21 Mar 2024 19:10:56 +0000
Message-ID: <285654.rc1534514676@nixpkgs.nixlore.dev>
In-Reply-To: <285654.patch.ee181285b1ed@nixpkgs.nixlore.dev>
References: <285654@nixpkgs.nixlore.dev> <285654.patch.ee181285b1ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285654#discussion_r1534514676
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -1991,6 +1992,37 @@ let
> [...]
> +            .contributes.configuration.properties."craftos-pc.executablePath.windows".default =
> +              "${lib.meta.getExe craftos-pc}"
> +          ' \
> +          < package.json \
> +          | sponge package.json
> +        '';
> +        meta = {
> +          description = "Open a CraftOS-PC window inside of Visual Studio Code";

```suggestion
          description = "A Visual Studio Code extension for opening a CraftOS-PC window";
```
* Feel free to improve on description.
* changelog is missing. (https://marketplace.visualstudio.com/items/jackmacwindows.craftos-pc/changelog)
* downloadPage is missing. (https://marketplace.visualstudio.com/items?itemName=jackmacwindows.craftos-pc)
