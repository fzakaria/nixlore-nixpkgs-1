From: "Redhawk18" <Redhawk18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edopro: Fixups
Date: Thu, 24 Oct 2024 16:08:16 +0000
Message-ID: <350820.rc1815314844@nixpkgs.nixlore.dev>
In-Reply-To: <350820.patch.4b411e35cb56@nixpkgs.nixlore.dev>
References: <350820@nixpkgs.nixlore.dev> <350820.patch.4b411e35cb56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/350820#discussion_r1815314844
X-GitHub-Login: Redhawk18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ed/edopro/update.py b/pkgs/by-name/ed/edopro/update.py
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#! nix-shell -i python -p nix-prefetch-github python3Packages.githubkit
> +#! nix-shell -i python -p nix-prefetch-github nix-prefetch-scripts python3Packages.githubkit

nix-prefetch-scripts is unneeded.
