From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clazy: 1.12 -> 1.13
Date: Tue, 31 Dec 2024 14:23:10 +0000
Message-ID: <369681.rc1900135931@nixpkgs.nixlore.dev>
In-Reply-To: <369681.patch.15332b265d59@nixpkgs.nixlore.dev>
References: <369681@nixpkgs.nixlore.dev> <369681.patch.15332b265d59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369681#discussion_r1900135931
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/clazy/default.nix b/pkgs/development/tools/analysis/clazy/default.nix
> @@ -45,12 +47,22 @@ stdenv.mkDerivation rec {
> [...]
> +  passthru = {
> +    updateScript = gitUpdater { };
> +  };
> +
>    meta = {
>      description = "Qt-oriented static code analyzer based on the Clang framework";
>      homepage = "https://github.com/KDE/clazy";
> +    changelog = "https://github.com/KDE/clazy/blob/${finalAttrs.version}/Changelog";

Missing v prefix
