From: "getchoo" <getchoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kryptor: .NET 6 -> 8
Date: Mon, 09 Dec 2024 22:25:32 +0000
Message-ID: <363629.rc1876849076@nixpkgs.nixlore.dev>
In-Reply-To: <363629.patch.2d8de12e2d4c@nixpkgs.nixlore.dev>
References: <363629@nixpkgs.nixlore.dev> <363629.patch.2d8de12e2d4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363629#discussion_r1876849076
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryptor/update.sh b/pkgs/by-name/kr/kryptor/update.sh
> @@ -0,0 +1,15 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts

```suggestion
#!nix-shell --pure -i bash -p bash cacert curl jq common-updater-scripts
```
Nit
