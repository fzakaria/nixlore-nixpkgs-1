From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Seafile: 10.0.1 -> 11.0.12
Date: Mon, 29 Jul 2024 06:07:55 +0000
Message-ID: <318727.rc1694621147@nixpkgs.nixlore.dev>
In-Reply-To: <318727.patch.e6e65f022cec@nixpkgs.nixlore.dev>
References: <318727@nixpkgs.nixlore.dev> <318727.patch.e6e65f022cec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318727#discussion_r1694621147
X-GitHub-Login: schmittlauch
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

A few of the function inputs appear to be unused, e.g libarchive, vala, oniguruma.
