From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add xdg-desktop-portal-termfilechooser and associated module
Date: Wed, 26 Jun 2024 18:39:15 +0000
Message-ID: <277531.rc1655360113@nixpkgs.nixlore.dev>
In-Reply-To: <277531.patch.edd34bced4b7@nixpkgs.nixlore.dev>
References: <277531@nixpkgs.nixlore.dev> <277531.patch.edd34bced4b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277531#discussion_r1655360113
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix b/pkgs/by-name/xd/xdg-desktop-portal-termfilechooser/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/GermainZ/xdg-desktop-portal-termfilechooser";
> +    description = "xdg-desktop-portal backend for wlroots and the likes of ranger";
> +    maintainers = with maintainers; [ soispha ];
> +    platforms = platforms.linux;
> +    license = licenses.mit;

```suggestion
    maintainers = with lib.maintainers; [ soispha ];
    platforms = lib.platforms.linux;
    license = lib.licenses.mit;
```
