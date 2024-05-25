From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] resholve: 0.10.2 -> 0.10.5
Date: Sat, 25 May 2024 21:14:36 +0000
Message-ID: <305845.rc1614893063@nixpkgs.nixlore.dev>
In-Reply-To: <305845.patch.4908b1a60422@nixpkgs.nixlore.dev>
References: <305845@nixpkgs.nixlore.dev> <305845.patch.4908b1a60422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305845#discussion_r1614893063
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/test.nix b/pkgs/development/misc/resholve/test.nix
> @@ -206,4 +223,71 @@ rec {
> [...]
> +} // lib.optionalAttrs stdenv.isLinux {
> +  inherit arch-install-scripts;
> +  inherit dgoss;
> +  inherit rancid;
> +  inherit unix-privesc-check;
> +  inherit wgnord;
> +  inherit wsl-vpnkit;
> +  inherit zxfer;

Those could be collapsed to one inherit per block.
