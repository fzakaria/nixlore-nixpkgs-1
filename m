From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sopwith: init at 2.3.0
Date: Tue, 20 Feb 2024 12:19:22 +0000
Message-ID: <290116.rc1495724885@nixpkgs.nixlore.dev>
In-Reply-To: <290116@nixpkgs.nixlore.dev>
References: <290116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290116#discussion_r1495724885
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sopwith/default.nix b/pkgs/games/sopwith/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  ];
> +
> +  preConfigure = "NOCONFIGURE=1 ./autogen.sh";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/fragglet/sdl-sopwith";
> +    description = "Classic biplane shoot ‘em-up game.";
> +    license = licenses.gpl2;

```suggestion
    license = licenses.gpl2Plus;
```

https://github.com/fragglet/sdl-sopwith/blob/trunk/COPYING.md and the header in various source files states gpl2 or later.
