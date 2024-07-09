From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] php.packages.phpspy: Add dependency needed for tracing & install flamegraph helper
Date: Tue, 09 Jul 2024 06:14:54 +0000
Message-ID: <325755.rc1669798007@nixpkgs.nixlore.dev>
In-Reply-To: <325755.patch.7f5a1170d009@nixpkgs.nixlore.dev>
References: <325755@nixpkgs.nixlore.dev> <325755.patch.7f5a1170d009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325755#discussion_r1669798007
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/php-packages/phpspy/default.nix b/pkgs/development/php-packages/phpspy/default.nix
> @@ -2,6 +2,9 @@
>    lib,
>    stdenv,
>    fetchFromGitHub,
> +  gnugrep,
> +  binutils,
> +  makeWrapper,

How about using `makeBinaryWrapper` by default?
