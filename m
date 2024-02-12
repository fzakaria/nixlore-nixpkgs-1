From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext3grep: init at 0.10.2
Date: Mon, 12 Feb 2024 09:23:27 +0000
Message-ID: <288134.rc1485910791@nixpkgs.nixlore.dev>
In-Reply-To: <288134.patch.597c5d2f710b@nixpkgs.nixlore.dev>
References: <288134@nixpkgs.nixlore.dev> <288134.patch.597c5d2f710b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288134#discussion_r1485910791
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/ext3grep/package.nix b/pkgs/by-name/ex/ext3grep/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    ./ext3grep-e2fsprogs-1.44.1.patch
> +  ];
> +
> +  buildPhase = ''
> +    ./configure --prefix=$out
> +    make
> +  '';
> +

```suggestion
```
this is unnecessary as the configure and build phases already do this.
