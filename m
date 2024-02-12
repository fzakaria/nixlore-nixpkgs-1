From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ext3grep: init at 0.10.2
Date: Mon, 12 Feb 2024 09:39:36 +0000
Message-ID: <288134.rc1485928645@nixpkgs.nixlore.dev>
In-Reply-To: <288134.rc1485910791@nixpkgs.nixlore.dev>
References: <288134@nixpkgs.nixlore.dev> <288134.rc1485910791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/288134#discussion_r1485928645
X-GitHub-Login: D3vil0p3r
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

@a-n-n-a-l-e-e if I remove it and I use the autoreconfHook, aclocal generates an error that is described here: https://www.mail-archive.com/debian-bugs-dist@lists.debian.org/msg1629458.html

Did you test it by removing that piece of code?
