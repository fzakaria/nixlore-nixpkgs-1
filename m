From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext3grep: init at 0.10.2
Date: Mon, 12 Feb 2024 10:13:52 +0000
Message-ID: <288134.rc1485973230@nixpkgs.nixlore.dev>
In-Reply-To: <288134.rc1485950614@nixpkgs.nixlore.dev>
References: <288134@nixpkgs.nixlore.dev> <288134.rc1485950614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288134#discussion_r1485973230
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

they are the first two patches listed in the debian [link](https://salsa.debian.org/pkg-security-team/ext3grep/-/tree/debian/master/debian/patches?ref_type=heads)
1. https://salsa.debian.org/pkg-security-team/ext3grep/-/blob/debian/master/debian/patches/001_fix-ftbfs-e2fsprogs_1.42-WIP-702.diff?ref_type=heads
2. https://salsa.debian.org/pkg-security-team/ext3grep/-/blob/debian/master/debian/patches/002_remove_i_dir_acl.diff?ref_type=heads
