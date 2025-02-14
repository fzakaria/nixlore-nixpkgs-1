From: "R1kaB3rN" <R1kaB3rN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Fri, 14 Feb 2025 16:50:29 +0000
Message-ID: <381975.rc1956448660@nixpkgs.nixlore.dev>
In-Reply-To: <381975.patch.28d75e82baa6@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.patch.28d75e82baa6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1956448660
X-GitHub-Login: R1kaB3rN
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -1,47 +1,55 @@
> [...]
> -  pythonPath = [
> -    python3Packages.filelock
> -    python3Packages.xlib
> -  ];
> +  pythonPath =
> +    with python3Packages;
> +    [
> +      filelock

The filelock dependency has been removed in 1.2.0+
