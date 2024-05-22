From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: format with nixfmt
Date: Wed, 22 May 2024 13:48:15 +0000
Message-ID: <313628.rc1609997951@nixpkgs.nixlore.dev>
In-Reply-To: <313628.rc1609832172@nixpkgs.nixlore.dev>
References: <313628@nixpkgs.nixlore.dev> <313628.rc1609832172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313628#discussion_r1609997951
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
> @@ -46,6 +46,7 @@ jobs:
>            NIX_FMT_PATHS_VSCODE_EXTS: pkgs/applications/editors/vscode/extensions
>            NIX_FMT_PATHS_PHP_PACKAGES: pkgs/development/php-packages
>            NIX_FMT_PATHS_BUILD_SUPPORT_PHP: pkgs/build-support/php
> +          NIX_FMT_PATHS_PYTHON_PACKAGES: pkgs/development/python-modules

I agree that the overall situation is unfortunate, but maybe this is less bad than having people reformat every file individually as they touch it?
