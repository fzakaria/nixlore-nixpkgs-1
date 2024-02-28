From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.rope: 1.9.0 -> 1.12.0
Date: Wed, 28 Feb 2024 00:59:22 +0000
Message-ID: <291884.rc1505201991@nixpkgs.nixlore.dev>
In-Reply-To: <291884.patch.4d27284016c1@nixpkgs.nixlore.dev>
References: <291884@nixpkgs.nixlore.dev> <291884.patch.4d27284016c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/291884#discussion_r1505201991
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rope/default.nix b/pkgs/development/python-modules/rope/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "rope";
> -  version = "1.9.0";
> +  version = "1.12.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.7";

```suggestion
  disabled = pythonOlder "3.8";
```
Could you please update `disabled`?
https://github.com/python-rope/rope/blob/faddd3a4ff9c1ffe34d471b5818c45d546b072f1/pyproject.toml#L5
