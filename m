From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Fri, 27 Sep 2024 23:22:14 +0000
Message-ID: <318727.rc1779300535@nixpkgs.nixlore.dev>
In-Reply-To: <318727.rc1694621147@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.rc1694621147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1779300535
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/seafile-server/default.nix b/pkgs/servers/seafile-server/default.nix
> @@ -1,48 +1,60 @@
> [...]
> +  libsearpc,
> +  openssl,
> +  fuse,
> +  libarchive,
> +  libjwt,
> +  curl,
> +  which,
> +  vala,

`libarchive`, `vala`, and `oniguruma` are all needed dependencies, the build will not complete without them.
`openssl` and `curl` seem unused though.
