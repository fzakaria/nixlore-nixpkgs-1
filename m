From: "Gerg-L" <Gerg-L@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wideriver: init at 1.1.0
Date: Thu, 23 May 2024 02:38:09 +0000
Message-ID: <311935.rc1610890223@nixpkgs.nixlore.dev>
In-Reply-To: <311935.patch.4697088fc0c3@nixpkgs.nixlore.dev>
References: <311935@nixpkgs.nixlore.dev> <311935.patch.4697088fc0c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311935#discussion_r1610890223
X-GitHub-Login: Gerg-L
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/wideriver/package.nix b/pkgs/by-name/wi/wideriver/package.nix
> @@ -0,0 +1,45 @@
> [...]
> +    description = "Tiling window manager for the river wayland compositor, inspired by dwm and xmonad";
> +    homepage = "https://github.com/alex-courtis/wideriver";
> +    license = lib.licenses.gpl3Only;
> +    mainProgram = "wideriver";
> +    platforms = lib.platforms.linux;
> +    maintainers = with lib.maintainers; [ clebs ];
> +  };
> +}

```suggestion
})
```
