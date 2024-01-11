From: "flandweber" <flandweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloudPackages: added e2e app
Date: Thu, 11 Jan 2024 11:29:55 +0000
Message-ID: <263332.rc1448707643@nixpkgs.nixlore.dev>
In-Reply-To: <263332.rc1447867799@nixpkgs.nixlore.dev>
References: <263332@nixpkgs.nixlore.dev> <263332.rc1447867799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/263332#discussion_r1448707643
X-GitHub-Login: flandweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nextcloud/packages/generate.sh b/pkgs/servers/nextcloud/packages/generate.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#! nix-shell -I nixpkgs=../../../.. -i bash -p nc4nix
> +#! nix-shell -I nixpkgs=../../../.. -i bash -p nc4nix jq

It used to be, together with yet another commit that updated all packages, but rebasing became too annoying which is why I squashed it.
