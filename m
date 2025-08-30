From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fltk14: 1.4.x-2021-12-21 -> 1.4.4, refactor
Date: Sat, 30 Aug 2025 12:20:33 +0000
Message-ID: <401257.rc2311921676@nixpkgs.nixlore.dev>
In-Reply-To: <401257.rc2311811254@nixpkgs.nixlore.dev>
References: <401257@nixpkgs.nixlore.dev> <401257.rc2311811254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401257#discussion_r2311921676
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
> @@ -1,5 +1,201 @@
> [...]
> +  meta = with lib; {
> +    description = "C++ cross-platform lightweight GUI library";
> +    homepage = "https://www.fltk.org";
> +    platforms = platforms.unix;
> +    # LGPL2 with static linking exception
> +    # https://www.fltk.org/COPYING.php
> +    license = licenses.lgpl2Only;
> +  };

Done.
