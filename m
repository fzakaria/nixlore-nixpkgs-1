From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] kryptor: .NET 6 -> 8
Date: Mon, 09 Dec 2024 22:34:54 +0000
Message-ID: <363629.rc1876857784@nixpkgs.nixlore.dev>
In-Reply-To: <363629.rc1876849076@nixpkgs.nixlore.dev>
References: <363629@nixpkgs.nixlore.dev> <363629.rc1876849076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363629#discussion_r1876857784
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/kryptor/update.sh b/pkgs/by-name/kr/kryptor/update.sh
> @@ -0,0 +1,15 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl jq common-updater-scripts

Why is `bash` needed? (also adding `nix` as the script uses `nix-instantiate`)
