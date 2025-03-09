From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvisual: remove SDL dependency and refactor
Date: Sun, 09 Mar 2025 14:52:24 +0000
Message-ID: <384912.rc1986342995@nixpkgs.nixlore.dev>
In-Reply-To: <384912.rc1986128345@nixpkgs.nixlore.dev>
References: <384912@nixpkgs.nixlore.dev> <384912.rc1986128345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384912#discussion_r1986342995
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
> @@ -2,26 +2,29 @@
> [...]
>    autoconf-archive,
>    glib,
> -  pkg-config,
> +  pkgconf,
> +  validatePkgConfig,
> +  testers,
> +  fullVariant ? false,
> +  withLvTool ? fullVariant,

Most likely not, I was overly cautious.
