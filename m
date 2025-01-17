From: "cherrypiejam" <cherrypiejam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Fri, 17 Jan 2025 03:20:27 +0000
Message-ID: <369283.rc1919498386@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1917285015@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1917285015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1919498386
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-typst-package.nix b/pkgs/build-support/build-typst-package.nix
> @@ -0,0 +1,42 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  yq-go,
> +}:
> +{

Added, but not sure how descriptive that needs to be. Lmk if I should make it more detailed
