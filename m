From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] silx: init at 2.1.1, fabio: init at 24.4.0
Date: Fri, 06 Sep 2024 08:20:06 +0000
Message-ID: <340000.rc1746698929@nixpkgs.nixlore.dev>
In-Reply-To: <340000.rc1746670550@nixpkgs.nixlore.dev>
References: <340000@nixpkgs.nixlore.dev> <340000.rc1746670550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340000#discussion_r1746698929
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/silx/package.nix b/pkgs/by-name/si/silx/package.nix
> @@ -0,0 +1,36 @@
> [...]
> +    matplotlib
> +    pyopengl
> +    python-dateutil
> +    pyside6
> +    fabio
> +  ];
> +
> +  meta = with lib; {

Fixed this (twice) by making `lib.maintainers` and `lib.licenses` explicit. Hope that was the original issue.
