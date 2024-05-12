From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.asdf: 2.13.0 -> 3.2.0, unbreak
Date: Sun, 12 May 2024 03:06:39 +0000
Message-ID: <309793.rc1597541027@nixpkgs.nixlore.dev>
In-Reply-To: <309793.patch.2e48435cfe2b@nixpkgs.nixlore.dev>
References: <309793@nixpkgs.nixlore.dev> <309793.patch.2e48435cfe2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309793#discussion_r1597541027
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asdf/default.nix b/pkgs/development/python-modules/asdf/default.nix
> @@ -1,98 +1,73 @@
> [...]
>  buildPythonPackage rec {
>    pname = "asdf";
> -  version = "2.13.0";
> -  format = "pyproject";
> +  version = "3.2.0";
> +  pyproject = true;
>  
>    disabled = pythonOlder "3.8";

```suggestion
  disabled = pythonOlder "3.9";
```
https://github.com/asdf-format/asdf/blob/694494d2c77cf0609b4f4e52b8a52c686f040602/pyproject.toml#L7
