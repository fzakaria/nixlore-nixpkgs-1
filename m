From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Refactor texinfo and update 7.0.3 -> 7.1
Date: Wed, 05 Jun 2024 10:53:19 +0000
Message-ID: <289690.rc1627507944@nixpkgs.nixlore.dev>
In-Reply-To: <289690.rc1623430238@nixpkgs.nixlore.dev>
References: <289690@nixpkgs.nixlore.dev> <289690.rc1623430238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289690#discussion_r1627507944
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texinfo/default.nix b/pkgs/development/tools/misc/texinfo/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +  gnulib,
> +  gawk,
> +  freebsd,
> +  ncurses,
> +  procps,
> +  # we are a dependency of gcc, this simplifies bootstraping
> +  interactive ? false,
> +}:

See the link to "Code conventions" above.
