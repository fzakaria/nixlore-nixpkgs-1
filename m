From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] viddy: 0.4.0 -> 1.0.1
Date: Thu, 22 Aug 2024 12:48:08 +0000
Message-ID: <336100.rc1726992599@nixpkgs.nixlore.dev>
In-Reply-To: <336100.patch.42e323cd7910@nixpkgs.nixlore.dev>
References: <336100@nixpkgs.nixlore.dev> <336100.patch.42e323cd7910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336100#discussion_r1726992599
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/viddy/update.sh b/pkgs/tools/misc/viddy/update.sh
> @@ -0,0 +1,44 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash nix-update curl coreutils jq common-updater-scripts nix-prefetch
> +
> +# adapted from pkgs/by-name/ya/yazi-unwrapped/update.sh
> +
> +set -eux

```suggestion
set -eou pipefail
```
