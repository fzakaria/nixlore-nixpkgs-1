From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvisual: remove SDL dependency and refactor
Date: Sun, 09 Mar 2025 14:51:54 +0000
Message-ID: <384912.rc1986342933@nixpkgs.nixlore.dev>
In-Reply-To: <384912.rc1986124188@nixpkgs.nixlore.dev>
References: <384912@nixpkgs.nixlore.dev> <384912.rc1986124188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384912#discussion_r1986342933
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
> @@ -2,19 +2,15 @@
> [...]
> +  pkgconf,
>    fullVariant ? false,
>    withLvTool ? fullVariant,
>    withExamples ? fullVariant,
>  }:
> -
> -# Remove when 0.5.x is published.
> -assert stdenv.hostPlatform != stdenv.buildPlatform -> !withLvTool;

This comment is moved, not added. Previously it was near the `configureFlags`.
