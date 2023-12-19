From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fable: 4.5.0 -> 4.9.0, added updateScript
Date: Tue, 19 Dec 2023 11:58:31 +0000
Message-ID: <275359.rc1431311410@nixpkgs.nixlore.dev>
In-Reply-To: <275359.rc1431305170@nixpkgs.nixlore.dev>
References: <275359@nixpkgs.nixlore.dev> <275359.rc1431305170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275359#discussion_r1431311410
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fable/update.sh b/pkgs/development/tools/fable/update.sh
> @@ -0,0 +1,39 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p curl gnused gawk nix-prefetch jq dotnet-sdk_6 nuget-to-nix

oh, in that case, awk is unused as well 😄
