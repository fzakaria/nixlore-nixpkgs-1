From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.eiswarnung: 1.2.0 -> 2.0.0
Date: Thu, 28 Dec 2023 10:20:59 +0000
Message-ID: <277267.rc1437541009@nixpkgs.nixlore.dev>
In-Reply-To: <277267.patch.5931919c3f58@nixpkgs.nixlore.dev>
References: <277267@nixpkgs.nixlore.dev> <277267.patch.5931919c3f58@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277267#discussion_r1437541009
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/eiswarnung/default.nix b/pkgs/development/python-modules/eiswarnung/default.nix
> @@ -13,7 +13,7 @@
>  
>  buildPythonPackage rec {
>    pname = "eiswarnung";
> -  version = "1.2.0";
> +  version = "2.0.0";
>    format = "pyproject";
>  
>    disabled = pythonOlder "3.9";

```suggestion
  disabled = pythonOlder "3.11";
```
Python3.10 is no longer supported.
https://github.com/klaasnicolaas/python-eiswarnung/blob/ff6b274f695730c9e0f8f331b84d0823a104ac07/pyproject.toml#L29
