From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] poco: add checkPhase
Date: Sat, 15 Mar 2025 15:33:40 +0000
Message-ID: <390150.rc1996979018@nixpkgs.nixlore.dev>
In-Reply-To: <390150.rc1996936241@nixpkgs.nixlore.dev>
References: <390150@nixpkgs.nixlore.dev> <390150.rc1996936241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390150#discussion_r1996979018
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/poco/package.nix b/pkgs/by-name/po/poco/package.nix
> @@ -67,8 +80,16 @@ stdenv.mkDerivation rec {
>        url = "https://patch-diff.githubusercontent.com/raw/pocoproject/poco/pull/4879.patch";
>        hash = "sha256-VFWuRuf0GPYFp43WKI8utl+agP+7a5biLg7m64EMnVo=";
>      })
> +    # failing on darwin, could perhaps be patched / a fix upstreamed later
> +    ./disable-broken-tests.patch

From the top of my head I cannot recall on which packages this happened, yet I was asked to apply patches conditionally if they targeted a specific platform.
