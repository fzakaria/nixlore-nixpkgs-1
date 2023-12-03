From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] maintainers-list.nix: Document (current) invitation process, add get-maintainer.sh
Date: Sun, 03 Dec 2023 00:21:49 +0000
Message-ID: <267084.rc1412899501@nixpkgs.nixlore.dev>
In-Reply-To: <267084.patch.a30c979f3786@nixpkgs.nixlore.dev>
References: <267084@nixpkgs.nixlore.dev> <267084.patch.a30c979f3786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/267084#discussion_r1412899501
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/get-maintainer.sh b/maintainers/scripts/get-maintainer.sh
> @@ -0,0 +1,72 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -i bash -p jq ncurses
> +# shellcheck shell=bash

This file needs some documentation. Both in `maintainers/scripts/README.md` (ideally linked to from `maintainers/README.md`) and at the top of this file.
