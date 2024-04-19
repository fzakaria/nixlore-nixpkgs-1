From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.devito: 4.8.3 -> 4.8.6
Date: Fri, 19 Apr 2024 13:59:57 +0000
Message-ID: <305047.rc1572422977@nixpkgs.nixlore.dev>
In-Reply-To: <305047.patch.873139fda339@nixpkgs.nixlore.dev>
References: <305047@nixpkgs.nixlore.dev> <305047.patch.873139fda339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305047#discussion_r1572422977
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/devito/default.nix b/pkgs/development/python-modules/devito/default.nix
> @@ -26,7 +26,7 @@
>  
>  buildPythonPackage rec {
>    pname = "devito";
> -  version = "4.8.3";
> +  version = "4.8.4";
>    format = "setuptools";

```suggestion
  pyproject = true;
```
Let's replace this old attribute with `pyproject = true`.
