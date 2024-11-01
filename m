From: "zi3m5f" <zi3m5f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprsome: init at 0.1.12
Date: Fri, 01 Nov 2024 17:42:16 +0000
Message-ID: <352677.rc1826116432@nixpkgs.nixlore.dev>
In-Reply-To: <352677.patch.e101d57e4448@nixpkgs.nixlore.dev>
References: <352677@nixpkgs.nixlore.dev> <352677.patch.e101d57e4448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352677#discussion_r1826116432
X-GitHub-Login: zi3m5f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprsome/package.nix b/pkgs/by-name/hy/hyprsome/package.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  meta = {
> +    description = "Awesome-like workspaces for Hyprland";
> +    homepage = "https://github.com/sopa0/hyprsome";
> +    license = lib.licenses.gpl3;
> +    maintainers = with lib.maintainers; [ bhasherbel ];
> +    platforms = lib.platforms.linux;
> +  };

```suggestion
    mainProgram = "hyprsome";
  };
```
