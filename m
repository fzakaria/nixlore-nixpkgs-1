From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux-pam: 1.6.1 -> 1.7.1
Date: Mon, 28 Jul 2025 14:12:45 +0000
Message-ID: <418255.rc2236664595@nixpkgs.nixlore.dev>
In-Reply-To: <418255.patch.868e7c10b9b4@nixpkgs.nixlore.dev>
References: <418255@nixpkgs.nixlore.dev> <418255.patch.868e7c10b9b4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/418255#discussion_r2236664595
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/linux-pam/package.nix b/pkgs/by-name/li/linux-pam/package.nix
> @@ -2,97 +2,116 @@
> [...]
> +    # "modules"
>    ];
>  
>    depsBuildBuild = [ buildPackages.stdenv.cc ];
> -  # autoreconfHook269 is needed for `suid-wrapper-path.patch` above.
> -  # pkg-config-unwrapped is needed for `AC_CHECK_LIB` and `AC_SEARCH_LIBS`
>    nativeBuildInputs = [
> +    cmake

Is cmake used for anything? It builds without it.
