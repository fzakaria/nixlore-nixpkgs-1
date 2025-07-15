From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixfmt[-rfc-style]: unstable -> 1.0.0
Date: Tue, 15 Jul 2025 20:03:52 +0000
Message-ID: <425068.rc2208545632@nixpkgs.nixlore.dev>
In-Reply-To: <425068.rc2205324026@nixpkgs.nixlore.dev>
References: <425068@nixpkgs.nixlore.dev> <425068.rc2205324026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425068#discussion_r2208545632
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flow-control/update.sh b/pkgs/by-name/fl/flow-control/update.sh
> @@ -1,5 +1,5 @@
>  #!/usr/bin/env nix-shell
> -#!nix-shell -i bash -p bash common-updater-scripts gnused nixfmt-rfc-style
> +#!nix-shell -i bash -p bash common-updater-scripts gnused nixfmt

I guess this would've been the more appropriate comment to reply with the issue I just created :) https://github.com/NixOS/nixpkgs/issues/425551

I'd probably not want to touch this so we don't break whatever workflow people are used to so far, until the issue is resolved.
