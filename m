From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xar: 1.6.1 -> 498
Date: Sun, 28 Jul 2024 20:58:26 +0000
Message-ID: <329721.rc1694323734@nixpkgs.nixlore.dev>
In-Reply-To: <329721.rc1694321050@nixpkgs.nixlore.dev>
References: <329721@nixpkgs.nixlore.dev> <329721.rc1694321050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329721#discussion_r1694323734
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xa/xar/package.nix b/pkgs/by-name/xa/xar/package.nix
> @@ -0,0 +1,178 @@
> [...]
> +      zlib
> +      libxml2
> +    ]
> +    ++ lib.optionals withExt2 [ e2fsprogs ]
> +    ++ lib.optionals withAcl [ acl ]
> +    ++ lib.optionals withBzip2 [ bzip2 ]
> +    ++ lib.optionals withLzma [ xz ]
> +    ++ lib.optionals stdenv.hostPlatform.isMusl [ musl-fts ];

Done.
