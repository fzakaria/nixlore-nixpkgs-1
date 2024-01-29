From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/netmaker: init alongside it's dependencies
Date: Mon, 29 Jan 2024 12:57:53 +0000
Message-ID: <283768.rc1469556913@nixpkgs.nixlore.dev>
In-Reply-To: <283768.patch.ad828be1ca61@nixpkgs.nixlore.dev>
References: <283768@nixpkgs.nixlore.dev> <283768.patch.ad828be1ca61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283768#discussion_r1469556913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/netclient/package.nix b/pkgs/by-name/ne/netclient/package.nix
> @@ -1,34 +1,69 @@
> [...]
> -, libX11
> +, installShellFiles
> +, makeWrapper
> +, nix-update-script
>  , stdenv
> -, darwin
> +, systemd
> +, ...

```suggestion
```
... are only useful when capturing the remaining variables in a variable
