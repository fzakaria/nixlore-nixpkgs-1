From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libvisual: remove SDL dependency and refactor
Date: Sun, 09 Mar 2025 15:26:25 +0000
Message-ID: <384912.rc1986350148@nixpkgs.nixlore.dev>
In-Reply-To: <384912.rc1986124081@nixpkgs.nixlore.dev>
References: <384912@nixpkgs.nixlore.dev> <384912.rc1986124081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384912#discussion_r1986350148
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libvisual/package.nix b/pkgs/by-name/li/libvisual/package.nix
> @@ -2,16 +2,21 @@
> [...]
>    SDL,
>    autoreconfHook,
>    autoconf-archive,
>    glib,
>    pkg-config,
> +  fullVariant ? false,
> +  withLvTool ? fullVariant,
> +  withExamples ? fullVariant,

I removed these flags.
