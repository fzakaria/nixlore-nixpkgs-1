From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] typst: add initial support for typst packages
Date: Thu, 16 Jan 2025 17:37:45 +0000
Message-ID: <369283.rc1918950039@nixpkgs.nixlore.dev>
In-Reply-To: <369283.rc1917285015@nixpkgs.nixlore.dev>
References: <369283@nixpkgs.nixlore.dev> <369283.rc1917285015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369283#discussion_r1918950039
X-GitHub-Login: philiptaron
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

I'd like to have _something_ when someone does `:doc buildTypstPackage` in the repl or navigates to https://noogle.dev/f/pkgs/buildTypstPackage (which would be like https://noogle.dev/f/pkgs/replaceVars).

I agree that having something in the manual would _also_ be a good idea, but there's no substitute for documentation at the site of the thing.
