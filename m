From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vscode-extensions: add 2 extensions
Date: Thu, 21 Mar 2024 18:59:06 +0000
Message-ID: <261740.rc1534490883@nixpkgs.nixlore.dev>
In-Reply-To: <261740.patch.6c5c83340ba9@nixpkgs.nixlore.dev>
References: <261740@nixpkgs.nixlore.dev> <261740.patch.6c5c83340ba9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261740#discussion_r1534490883
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
> @@ -3889,6 +3904,21 @@ let
> [...]
> +        mktplcRef = {
> +          name = "json";
> +          publisher = "ZainChen";
> +          version = "2.0.2";
> +          sha256 = "sha256-nC3Q8KuCtn/jg1j/NaAxWGvnKe/ykrPm2PUjfsJz8aI=";
> +        };
> +        meta = {
> +          description = "This extension adds json support for Visual Studio Code";

```suggestion
          changelog = "https://marketplace.visualstudio.com/items/ZainChen.json/changelog";
          description = "A Visual Studio Code extension for json support";
```
