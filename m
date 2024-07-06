From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nagstamon: 3.2.1 > 3.14.0
Date: Sat, 06 Jul 2024 17:43:27 +0000
Message-ID: <324033.rc1667398819@nixpkgs.nixlore.dev>
In-Reply-To: <324033.rc1667196149@nixpkgs.nixlore.dev>
References: <324033@nixpkgs.nixlore.dev> <324033.rc1667196149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324033#discussion_r1667398819
X-GitHub-Login: liberodark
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

because i want to change the maintainer or probably i can set pSub & Me ?
