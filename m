From: "UnsolvedCypher" <UnsolvedCypher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 31 Dec 2024 01:35:03 +0000
Message-ID: <367229.rc1899874332@nixpkgs.nixlore.dev>
In-Reply-To: <367229.patch.dd33ae51e1fc@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev> <367229.patch.dd33ae51e1fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#discussion_r1899874332
X-GitHub-Login: UnsolvedCypher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -1,24 +1,31 @@
> [...]
> +  ninja,
>    getent,
>    libiconv,
>    pcre2,
> +  pkg-config,
> +  sphinx,
>    gettext,
>    ncurses,

I believe ncurses is no longer a compile-time dependency, see [the current build instructions](https://github.com/fish-shell/fish-shell/?tab=readme-ov-file#dependencies-1) (vs [those of 3.7.1](https://github.com/fish-shell/fish-shell/blob/3.7.1/README.rst#dependencies-1)).
