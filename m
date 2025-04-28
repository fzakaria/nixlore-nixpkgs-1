From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hyperhdr: unvendoring
Date: Mon, 28 Apr 2025 20:41:42 +0000
Message-ID: <399079.rc2064582023@nixpkgs.nixlore.dev>
In-Reply-To: <399079.patch.650017cd9824@nixpkgs.nixlore.dev>
References: <399079@nixpkgs.nixlore.dev> <399079.patch.650017cd9824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399079#discussion_r2064582023
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperhdr/package.nix b/pkgs/by-name/hy/hyperhdr/package.nix
> @@ -23,13 +30,13 @@ in
> [...]
>  
>    src = fetchFromGitHub {
>      owner = "awawa-dev";
>      repo = "HyperHDR";
>      tag = "v${version}";
> -    hash = "sha256-agIWtDlMwjD0sGX2ntFwqROzUsl8tY3nRbmFvvOVh4o=";
> +    hash = "sha256-S4in3fVjbkPfQe7ubuoUJ6AKha2luSjZPFS55aSo2jU=";
>    };

```
error: hash mismatch in fixed-output derivation '/nix/store/gxvk0k2nxx3334wj5krxxih75nkrd0k4-source.drv':
        likely URL: https://github.com/awawa-dev/HyperHDR/archive/refs/tags/v21.0.0.0.tar.gz
         specified: sha256-S4in3fVjbkPfQe7ubuoUJ6AKha2luSjZPFS55aSo2jU=
            got:    sha256-CSggawgUPkpeADc8VXs5FA+ubZAtrtTu0qYgIWA0V/c=
