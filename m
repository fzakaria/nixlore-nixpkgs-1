From: "cybardev" <cybardev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyrefly: 0.17.1 -> 0.20.2; refactor
Date: Thu, 19 Jun 2025 02:59:35 +0000
Message-ID: <417968.rc2155950629@nixpkgs.nixlore.dev>
In-Reply-To: <417968.patch.5a8e4e32d403@nixpkgs.nixlore.dev>
References: <417968@nixpkgs.nixlore.dev> <417968.patch.5a8e4e32d403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417968#discussion_r2155950629
X-GitHub-Login: cybardev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -1,41 +1,30 @@
> [...]
> -    hash = "sha256-w4ivRtmApXiXQT95GI4vvYBop7yxdbbkpW+YTyFtgXM=";
> -  };
> -
> -  cargoDeps = rustPlatform.fetchCargoVendor {
> -    inherit src;
> -    hash = "sha256-Op5ueVkzZTiJ1zeBGVi8oeLcfSzXMYfk5zEg4OGyA5g=";
> +  version = "0.20.2";
> +  src = fetchFromGitHub {

`minor-nitpick` (can ignore): Consider using some more newlines to separate different parts. Mainly one above `L11` and below `L22`.
