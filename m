From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 11 Nov 2024 18:06:16 +0000
Message-ID: <355053.rc1837033673@nixpkgs.nixlore.dev>
In-Reply-To: <355053.rc1836956252@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.rc1836956252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1837033673
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/yarn-berry/default.nix b/pkgs/development/tools/yarn-berry/default.nix
> @@ -1,4 +1,12 @@
> [...]
> +  fetchFromGitHub,
> +  lib,
> +  nodejs,
> +  stdenv,
> +  testers,
> +  yarn,
> +  berryVersion ? 4,
> +}:

done
