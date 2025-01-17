From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] doc/neovim: better document the wrappers
Date: Fri, 17 Jan 2025 01:06:54 +0000
Message-ID: <373805.rc1919423971@nixpkgs.nixlore.dev>
In-Reply-To: <373805.patch.3cfdac0f3258@nixpkgs.nixlore.dev>
References: <373805@nixpkgs.nixlore.dev> <373805.patch.3cfdac0f3258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373805#discussion_r1919423971
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
> @@ -1,22 +1,40 @@
> [...]
>  ```nix
>  neovim.override {
>    configure = {
>      customRC = ''
>        # here your custom configuration goes!
>      '';
> +    packages.myVimPackage = with pkgs.vimPlugins; {
> +      # see examples below how to use custom packages

```suggestion
      # See examples below on how to use custom packages.
```
