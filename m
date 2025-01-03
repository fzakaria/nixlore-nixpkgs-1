From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] v2rayn: 7.4.1 -> 7.6.2
Date: Fri, 03 Jan 2025 01:32:24 +0000
Message-ID: <367858.rc1901409162@nixpkgs.nixlore.dev>
In-Reply-To: <367858.patch.6abc676b1700@nixpkgs.nixlore.dev>
References: <367858@nixpkgs.nixlore.dev> <367858.patch.6abc676b1700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367858#discussion_r1901409162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/v2/v2rayn/update.sh b/pkgs/by-name/v2/v2rayn/update.sh
> @@ -0,0 +1,8 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p bash nixVersions.latest nix-update

```suggestion
#!nix-shell -i bash -p bash nix nix-update
```
