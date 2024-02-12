From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext3grep: init at 0.10.2
Date: Mon, 12 Feb 2024 10:21:26 +0000
Message-ID: <288134.rc1485981931@nixpkgs.nixlore.dev>
In-Reply-To: <288134.rc1485950614@nixpkgs.nixlore.dev>
References: <288134@nixpkgs.nixlore.dev> <288134.rc1485950614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288134#discussion_r1485981931
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ex/ext3grep/package.nix b/pkgs/by-name/ex/ext3grep/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ e2fsprogs ];
> +
> +  patches = [
> +    ./ext3grep-build.patch
> +    ./ext3grep-e2fsprogs-1.44.1.patch
> +  ];

> I retrieved those two files from [Arch Linux repository](https://gitlab.archlinux.org/archlinux/packaging/packages/ext3grep) but I cannot find the same patches in that Debian link. Should do apply also the salsa.debian patches?

you can also use fetchpatch to pull them from the arch repo too. there are likely examples in nixpkgs if you grep for the base url.
