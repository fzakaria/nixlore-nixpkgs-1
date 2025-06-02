From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/eval/compare/get-nixos-module-maintainers.nix: init
Date: Mon, 02 Jun 2025 09:29:59 +0000
Message-ID: <413097.rc2120571542@nixpkgs.nixlore.dev>
In-Reply-To: <413097@nixpkgs.nixlore.dev>
References: <413097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413097#discussion_r2120571542
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/get-nixos-module-maintainers/main.sh b/maintainers/scripts/get-nixos-module-maintainers/main.sh
> @@ -0,0 +1,60 @@
> +#!/usr/bin/env bash

Wouldn't it be better to use `nix-shell` and declare the dependencies the scripts needs ?
