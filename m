From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] graphene-hardened-malloc: add updateScript
Date: Sun, 01 Dec 2024 04:52:10 +0000
Message-ID: <360468.rc1864734701@nixpkgs.nixlore.dev>
In-Reply-To: <360468.patch.0771f98845a4@nixpkgs.nixlore.dev>
References: <360468@nixpkgs.nixlore.dev> <360468.patch.0771f98845a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360468#discussion_r1864734701
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gr/graphene-hardened-malloc/update.sh b/pkgs/by-name/gr/graphene-hardened-malloc/update.sh
> @@ -0,0 +1,9 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl common-updater-scripts

```suggestion
#!nix-shell -i bash -p curl common-updater-scripts
# shellcheck shell=bash
```
Hints for ShellCheck are good while editing
