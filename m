From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vunit: init at 4.7.0
Date: Thu, 22 Aug 2024 13:54:57 +0000
Message-ID: <336227.rc1727109701@nixpkgs.nixlore.dev>
In-Reply-To: <336227.r2254601102@nixpkgs.nixlore.dev>
References: <336227@nixpkgs.nixlore.dev> <336227.r2254601102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336227#discussion_r1727109701
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vunit/default.nix b/pkgs/development/python-modules/vunit/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  lib,
> +  buildPythonPackage,
> +  fetchPypi,
> +  pythonOlder,
> +  pytestCheckHook,
> +  colorama,
> +  ghdl,
> +  ...

```suggestion
```
