From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagstamon: 3.2.1 > 3.14.0
Date: Fri, 05 Jul 2024 22:51:34 +0000
Message-ID: <324033.rc1667196149@nixpkgs.nixlore.dev>
In-Reply-To: <324033.patch.0433f701615b@nixpkgs.nixlore.dev>
References: <324033@nixpkgs.nixlore.dev> <324033.patch.0433f701615b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324033#discussion_r1667196149
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/nagstamon/default.nix b/pkgs/tools/misc/nagstamon/default.nix
> @@ -2,26 +2,23 @@
> [...]
> -    homepage = "https://nagstamon.ifw-dresden.de/";
> +    homepage = "https://nagstamon.de/";
>      license = licenses.gpl2Plus;
> -    maintainers = with maintainers; [ pSub ];
> -    # fails to install with:
> -    # TypeError: cannot unpack non-iterable bool object
> -    broken = true;
> +    maintainers = with maintainers; [ liberodark ];

Is there are reason you're removing `pSub` as maintainer?
