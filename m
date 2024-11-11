From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pmars: init at 0.9.4
Date: Mon, 11 Nov 2024 02:53:47 +0000
Message-ID: <347177.rc1835896705@nixpkgs.nixlore.dev>
In-Reply-To: <347177.rc1835693259@nixpkgs.nixlore.dev>
References: <347177@nixpkgs.nixlore.dev> <347177.rc1835693259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347177#discussion_r1835896705
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pm/pmars/package.nix b/pkgs/by-name/pm/pmars/package.nix
> @@ -0,0 +1,110 @@
> [...]
> +  stdenv,
> +  lib,
> +  fetchzip,
> +  installShellFiles,
> +  libX11,
> +  ncurses,
> +  pkg-config,
> +  graphxMode ? "${if stdenv.hostPlatform.isLinux then "XWIN" else "CURSES"}GRAPHX",

Yes
