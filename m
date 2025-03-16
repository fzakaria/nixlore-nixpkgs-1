From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sdl3-ttf: init at 3.2.0, maintainers: add charain
Date: Sun, 16 Mar 2025 11:47:48 +0000
Message-ID: <390310.rc1997570196@nixpkgs.nixlore.dev>
In-Reply-To: <390310.rc1997565567@nixpkgs.nixlore.dev>
References: <390310@nixpkgs.nixlore.dev> <390310.rc1997565567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390310#discussion_r1997570196
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdl3-ttf/package.nix b/pkgs/by-name/sd/sdl3-ttf/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    sha256 = "0hp3r814866bn56m5q70m79b2pw92jj1v39vbabqfn6g1rdz5bks";
> +  };
> +
> +  patches = [
> +    (fetchpatch {
> +      url = "https://github.com/libsdl-org/SDL_ttf/commit/ad2ffa8.patch";
> +      sha256 = "1qyc0dfyyqang2dc2ma9gf3nhl2afafg33hga119jd6lbrbfrq58";
> +    })

> Also with fetching github diffs to patch, do `?full_index=1` or you run the risk of it not being reproducible afaik.

`fetchpatch` strips indexes so I don't think it matters. Do you know some examples where it was broken?
