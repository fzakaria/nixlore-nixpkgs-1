From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprsome: init at 0.1.12
Date: Wed, 06 Nov 2024 04:31:41 +0000
Message-ID: <352677.rc1830375471@nixpkgs.nixlore.dev>
In-Reply-To: <352677.patch.e101d57e4448@nixpkgs.nixlore.dev>
References: <352677@nixpkgs.nixlore.dev> <352677.patch.e101d57e4448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352677#discussion_r1830375471
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprsome/package.nix b/pkgs/by-name/hy/hyprsome/package.nix
> @@ -0,0 +1,28 @@
> [...]
> +  };
> +
> +  cargoHash = "sha256-Jqx77/PDWEJ+NPJN2R6n4w9nVPXQoHeuVfYKUB3i9Lg=";
> +
> +  meta = {
> +    description = "Awesome-like workspaces for Hyprland";
> +    homepage = "https://github.com/sopa0/hyprsome";
> +    license = lib.licenses.gpl3;

```suggestion
    license = lib.licenses.gpl3Only;
```

`lib.licenses.gpl3` is deprecated.
