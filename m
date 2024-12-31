From: "UnsolvedCypher" <UnsolvedCypher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] fish: 3.7.1 -> 4.0
Date: Tue, 31 Dec 2024 04:01:49 +0000
Message-ID: <367229.rc1899904291@nixpkgs.nixlore.dev>
In-Reply-To: <367229.rc1899874332@nixpkgs.nixlore.dev>
References: <367229@nixpkgs.nixlore.dev> <367229.rc1899874332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367229#discussion_r1899904291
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

Good catch, thanks!
