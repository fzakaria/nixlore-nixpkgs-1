From: "nazarewk" <nazarewk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/hardware.display: init module
Date: Tue, 16 Jul 2024 08:42:00 +0000
Message-ID: <279789.rc1678997866@nixpkgs.nixlore.dev>
In-Reply-To: <279789.rc1678815393@nixpkgs.nixlore.dev>
References: <279789@nixpkgs.nixlore.dev> <279789.rc1678815393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279789#discussion_r1678997866
X-GitHub-Login: nazarewk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edido/package.nix b/pkgs/by-name/ed/edido/package.nix
> @@ -0,0 +1,19 @@
> [...]
> +, diffutils
> +, findutils
> +, coreutils
> +, firmwarePaths ? [
> +    "/run/current-system/firmware"
> +  ]
> +}:
> +writeShellApplication {

I would like to keep it, to initially test config on a running system before rebooting, but I could simply move it to my own repo.
