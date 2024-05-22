From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: format with nixfmt
Date: Wed, 22 May 2024 13:48:52 +0000
Message-ID: <313628.rc1609999002@nixpkgs.nixlore.dev>
In-Reply-To: <313628.rc1609832172@nixpkgs.nixlore.dev>
References: <313628@nixpkgs.nixlore.dev> <313628.rc1609832172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313628#discussion_r1609999002
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check-nix-format.yml b/.github/workflows/check-nix-format.yml
> @@ -46,6 +46,7 @@ jobs:
>            NIX_FMT_PATHS_VSCODE_EXTS: pkgs/applications/editors/vscode/extensions
>            NIX_FMT_PATHS_PHP_PACKAGES: pkgs/development/php-packages
>            NIX_FMT_PATHS_BUILD_SUPPORT_PHP: pkgs/build-support/php
> +          NIX_FMT_PATHS_PYTHON_PACKAGES: pkgs/development/python-modules

What I understand from this is:
- The CI action does not check new files in a PR
- The CI action will notice wrong formatting once merged into master, and subsequentl fail

Is that anything that can be sorted out in a reasonable timeframe? While Python is a very busy package set, other consumers of the CI action are surely dealing with that issue as well.
