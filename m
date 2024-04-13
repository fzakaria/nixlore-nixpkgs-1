From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add nixos-needsreboot to NixOS
Date: Sat, 13 Apr 2024 07:44:54 +0000
Message-ID: <303764.rc1563842637@nixpkgs.nixlore.dev>
In-Reply-To: <303764.patch.d2c54b51ef49@nixpkgs.nixlore.dev>
References: <303764@nixpkgs.nixlore.dev> <303764.patch.d2c54b51ef49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303764#discussion_r1563842637
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nixos-needsreboot/package.nix b/pkgs/by-name/ni/nixos-needsreboot/package.nix
> @@ -0,0 +1,25 @@
> [...]
> +    hash = "sha256-rVH89tir0DIBRaU1jbDEUytaFFJTVSw/Tmcdr1KOJ5w=";
> +  };
> +
> +  cargoHash = "sha256-Q6eSB4jS+gy/zxSUy2x3MeWYrryvbo97UI8+5GSrvE0=";
> +
> +  meta = with lib; {
> +    description = "Determine if you need to reboot your NixOS machine";
> +    homepage = "https://github.com/thefossguy/nixos-needsrebuild";

```suggestion
    homepage = "https://github.com/thefossguy/nixos-needsreboot";
```
