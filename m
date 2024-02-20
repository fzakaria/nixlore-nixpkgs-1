From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sopwith: init at 2.3.0
Date: Tue, 20 Feb 2024 12:04:37 +0000
Message-ID: <290116.rc1495706075@nixpkgs.nixlore.dev>
In-Reply-To: <290116.r1890254546@nixpkgs.nixlore.dev>
References: <290116@nixpkgs.nixlore.dev> <290116.r1890254546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/290116#discussion_r1495706075
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sopwith/default.nix b/pkgs/games/sopwith/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  buildInputs = [
> +    glib
> +    SDL2
> +    libGL
> +  ];
> +
> +  preConfigure = "NOCONFIGURE=1 ./autogen.sh";

```suggestion
```
