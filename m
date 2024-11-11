From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add yarn-berry3 and yarn-berry4 to fetch and use version 2 yarn.lock files
Date: Mon, 11 Nov 2024 16:49:31 +0000
Message-ID: <355053.rc1836956252@nixpkgs.nixlore.dev>
In-Reply-To: <355053.patch.e9079eafd76a@nixpkgs.nixlore.dev>
References: <355053@nixpkgs.nixlore.dev> <355053.patch.e9079eafd76a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355053#discussion_r1836956252
X-GitHub-Login: doronbehar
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

It'd be a bit nicer if the formatting change would come before the `yarn-berry` 3 commit. Also, the commit title should be: `yarn-berry3: init at 3.8.6`.
