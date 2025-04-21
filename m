From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff-lsp: remove
Date: Mon, 21 Apr 2025 07:29:24 +0000
Message-ID: <400455.rc2052074902@nixpkgs.nixlore.dev>
In-Reply-To: <400455.patch.090f9b33f513@nixpkgs.nixlore.dev>
References: <400455@nixpkgs.nixlore.dev> <400455.patch.090f9b33f513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400455#discussion_r2052074902
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
> @@ -683,7 +683,7 @@ mapAliases ({
>    ruamel_base = ruamel-base; # added 2021-11-01
>    ruamel_yaml = ruamel-yaml; # added 2021-11-01
>    ruamel_yaml_clib = ruamel-yaml-clib; # added 2021-11-01
> -  inherit (super.pkgs) ruff-lsp; # added 2023-06-23
> +  ruff-lsp = throw "ruff-lsp has been deprecated, use ruff server instead"; # added 2025-04-21

```suggestion
  ruff-lsp = throw "ruff-lsp has been deprecated, use `ruff server` instead"; # added 2025-04-21
```
Or 'ruff server' (with quotes) to make it clear that it is a command.
