From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wideriver: init at 1.1.0
Date: Wed, 15 May 2024 13:02:10 +0000
Message-ID: <311935.rc1601604581@nixpkgs.nixlore.dev>
In-Reply-To: <311935@nixpkgs.nixlore.dev>
References: <311935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311935#discussion_r1601604581
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/wideriver/default.nix b/pkgs/applications/window-managers/wideriver/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    export PREFIX=""
> +
> +    make install
> +  '';
> +
> +  meta = with lib; {
> +    description = "Tiling window manager for the river wayland compositor, inspired by dwm and xmonad";
> +    homepage  = "https://github.com/alex-courtis/wideriver";

```suggestion
    homepage = "https://github.com/alex-courtis/wideriver";
```
extra space. you can use https://github.com/nix-community/nixpkgs-fmt for convenience
